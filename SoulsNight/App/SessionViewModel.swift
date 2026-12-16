//
//  SessionViewModel.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 14.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class SessionViewModel {
    private let authService: AuthServiceProtocol
    private(set) var isAuthenticated: Bool?
    private(set) var errorMessage: String?
    
    init(authService: AuthServiceProtocol) {
        self.authService = authService
    }
    
    func observeAuthState() {
        authService.observeAuthState{ [weak self] isAuthenticated in
            self?.isAuthenticated = isAuthenticated
        }
    }
    
    func stopObservingAuthState() {
        authService.stopObservingAuthState()
    }
    
    func signOut() {
        do {
            try authService.signOut()
            errorMessage = nil
        } catch {
            errorMessage = AuthError.message(for: error)
        }
    }
}
