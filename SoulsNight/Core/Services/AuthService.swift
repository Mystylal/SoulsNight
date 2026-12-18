//
//  AuthService.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 14.12.2026.
//

import Foundation
import FirebaseAuth

protocol AuthServiceProtocol {
    var currentUserId: String? { get }
    func fetchIdToken() async throws -> String
    func signIn(email: String, password: String) async throws
    func signUp(email: String, password: String) async throws
    func signOut() throws
    func resetPassword(email: String) async throws
    func observeAuthState(_ completion: @escaping (Bool) -> Void)
    func stopObservingAuthState()
}

final class AuthService: AuthServiceProtocol {
    private var authStateHandle: NSObjectProtocol?
    var currentUserId: String? { Auth.auth().currentUser?.uid}
    func fetchIdToken() async throws -> String {
        guard let user = Auth.auth().currentUser else {
            throw URLError(.userAuthenticationRequired)
        }
        return try await user.getIDToken()
    }
    func signIn(email: String, password: String) async throws {
        try await Auth.auth().signIn(withEmail: email, password: password)
    }
    
    func signUp(email: String, password: String) async throws {
        try await Auth.auth().createUser(withEmail: email, password: password)
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
    
    func resetPassword(email: String) async throws {
        try await Auth.auth().sendPasswordReset(withEmail: email)
    }
    
    func observeAuthState(_ completion: @escaping (Bool) -> Void) {
        stopObservingAuthState()
        
        authStateHandle = Auth.auth().addStateDidChangeListener {_,user in completion(user != nil)
        }
    }
    
    func stopObservingAuthState() {
        guard let authStateHandle else { return }
        Auth.auth().removeStateDidChangeListener(authStateHandle)
        self.authStateHandle = nil
    }
}
