//
//  HintService.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 20.12.2026.
//

import Foundation
import FirebaseFirestore

protocol HintServiceProtocol{
    func fetchHint(appID: String, achievementID: String) async throws -> AchievementHint?
}

final class HintService: HintServiceProtocol {
    private let database: Firestore
    
    init(database: Firestore = Firestore.firestore()) {
        self.database = database
    }
    
    func fetchHint(appID: String, achievementID: String) async throws -> AchievementHint? {
        let document = try await database.collection("games").document(appID).collection("hints").document(achievementID).getDocument()
        guard document.exists else {
            return nil
        }
        
        return try document.data(as: AchievementHint.self)
    }
}

