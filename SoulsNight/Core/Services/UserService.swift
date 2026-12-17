//
//  UserService.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 17.12.2026.
//

import Foundation
import FirebaseFirestore

protocol UserServiceProtocol {
    func fetchSteamID(userID: String) async throws -> String?
    func saveSteamID(_ steamID: String, userID: String) async throws
    func deleteSteamID(userID: String) async throws
}

final class UserService: UserServiceProtocol {
    private let database: Firestore
    
    init(database: Firestore = Firestore.firestore()) {
        self.database = database
    }
    
    private func userDocument(userID: String) -> DocumentReference {
        database.collection("users").document(userID)
    }
    
    func fetchSteamID(userID: String) async throws -> String? {
        let document = try await userDocument(userID: userID).getDocument()
        return document.data()?["steamID"] as? String
    }
    
    func saveSteamID(_ steamID: String, userID: String) async throws {
        try await userDocument(userID: userID).setData(["steamID": steamID], merge: true)
    }
    
    func deleteSteamID(userID: String) async throws {
        try await userDocument(userID: userID).delete()
    }
}
