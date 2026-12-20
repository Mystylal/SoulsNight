//
//  chievementDetailsViewModel.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 20.12.2026.
//

import Foundation
import Observation

enum AchievementDetailsState{
    case initial
    case loading
    case loaded(AchievementHint)
    case empty
    case failure(String)
}

@MainActor
@Observable
final class AchievementDetailsViewModel {
    private let hintService: HintServiceProtocol
    
    private(set) var state: AchievementDetailsState = .initial
    
    init(hintService: HintServiceProtocol) {
        self.hintService = hintService
    }
    
    func loadHint(appID: String, achievementID: String) async{
        if case .loading = state {
            return
        }
        
        state = .loading
        
        do {
            guard let hint = try await hintService.fetchHint(appID: appID, achievementID: achievementID) else {
                state = .empty
                return
            }
            state = .loaded(hint)
        } catch {
            self.state = .failure("Не удалось загрузить подсказку")
        }
    }
}

