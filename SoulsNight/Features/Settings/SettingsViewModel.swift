//
//  SettingsViewModel.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 17.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class SettingsViewModel {
    private let authService: AuthServiceProtocol
    private let userService: UserServiceProtocol
    var steamID = ""
    
    private(set) var savedSteamID: String?
    private(set) var state: SettingsState = .initial
    
    init(authService: AuthServiceProtocol, userService: UserServiceProtocol) {
        self.authService = authService
        self.userService = userService
    }
    
    func loadSteamID() async {
        guard state != .loading else { return }
        guard let userID = authService.currentUserId else {
            state = .failure("Необходимо войти в аккаунт")
            return
        }
        state = .loading
        
        do {
            savedSteamID = try await userService.fetchSteamID(userID: userID)
            steamID = savedSteamID ?? ""
            state = .loaded
        } catch {
            state = .failure("Не удалось загрузить Steam ID")
        }
    }
    
    func saveSteamID() async {
        guard state != .loading else { return }
        guard validateSteamID() else { return }
        guard let userID = authService.currentUserId else {
            state = .failure("Необходимо войти в аккаунт")
            return
        }
        let id = steamID
        state = .loading
        
        do {
            try await userService.saveSteamID(id, userID: userID)
            savedSteamID = id
            state = .saved
        } catch {
            state = .failure("Не удалось сохранить Steam ID")
        }
    }
    
    func deleteSteamID() async {
        guard state != .loading else { return }
        guard let userID = authService.currentUserId else {
            state = .failure("Необходимо войти в аккаунт")
            return
        }
        state = .loading
        
        do {
            try await userService.deleteSteamID(userID: userID)
            savedSteamID = nil
            steamID = ""
            state = .deleted
        } catch {
            self.state = .failure("Не удалось удалить Steam ID")
        }
    }
    
    private func validateSteamID() -> Bool {
        steamID = steamID.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !steamID.isEmpty else {
            state = .failure("Введите Steam ID")
            return false
        }
        guard steamID.count == 17, steamID.allSatisfy({ $0.isNumber && $0.isASCII}) else {
            state = .failure("Steam ID должен содержать 17 цифр")
            return false
        }
        return true
    }
}
