//
//  AchievementsViewModel.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 18.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class AchievementsViewModel {
    private let authService: AuthServiceProtocol
    private let userService: UserServiceProtocol
    private let steamService: SteamServiceProtocol

    private(set) var state: AchievementsState = .initial
    init(authService: AuthServiceProtocol, userService: UserServiceProtocol, steamService: SteamServiceProtocol) {
        self.authService = authService
        self.userService = userService
        self.steamService = steamService
    }

    func loadAchievements(appID: String) async {
        if case .loading = state { return }
        guard let userID = authService.currentUserId else {
            state = .failure("Необходимо войти в аккаунт")
            return
        }
        state = .loading

        do {
            guard let steamID = try await userService.fetchSteamID(userID: userID) else {
                state = .steamNotLinked
                return
            }
            let achievements = try await steamService.fetchAchievements(steamID: steamID, appID: appID)
            state = .loaded(achievements)
        } catch {
            state = .failure("Не удалось загрузить достижения. Проверьте подключение к интернету и попробуйте снова")
        }
    }
}
