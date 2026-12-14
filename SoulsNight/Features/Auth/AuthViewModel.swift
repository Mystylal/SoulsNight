//
//  AuthViewModel.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 14.12.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class AuthViewModel {
    private let authService: AuthServiceProtocol
    var email = ""
    var password = ""
    var confirmPassword = ""
    private(set) var state: AuthState = .initial
    
    init(authService: AuthServiceProtocol) {
        self.authService = authService
    }
    
    func signIn() async {
        guard state != .loading else { return }
        guard validatePassword() else { return }
        state = .loading
        
        do {
            try await authService.signIn(email: email, password: password)
            state = .authenticated
        } catch {
            state = .failure(AuthError.message(for: error))
        }
    }
    
    func signUp() async {
        guard state != .loading else { return }
        guard validatePassword() else { return }
        
        guard password.count >= 6 else {
            state = .failure("Пароль должен содержать минимум 6 символов")
            return
        }
        
        guard password == confirmPassword else {
            state = .failure("Пароли не совпадают")
            return
        }
    
        state = .loading
        
        do {
            try await authService.signUp(email: email, password: password)
            state = .authenticated
        } catch {
            state = .failure(AuthError.message(for: error))
        }
        
    }
    
    func resetForm() {
        state = .initial
        password = ""
        confirmPassword = ""
    }
    
    private func validateEmail() -> Bool {
        email = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !email.isEmpty else {
            state = .failure("Введите электронную почту")
            return false
        }
        return true
    }
    
    private func validatePassword() -> Bool {
        guard validateEmail() else { return false }
        
        guard !password.isEmpty else {
            state = .failure("Введите пароль")
            return false
        }
        return true
    }
    
    func resetPassword() async {
        guard state != .loading else { return }
        guard validateEmail() else { return }
        state = .loading
        
        do {
            try await authService.resetPassword(email: email)
            state = .passwordResetSent
        } catch {
            state = .failure(AuthError.message(for: error))
        }
        
    }
}
