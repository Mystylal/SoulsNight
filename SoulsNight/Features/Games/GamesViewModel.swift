//
//  GamesViewModel.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 13.12.2026.
//

import Foundation
import Observation

@Observable
final class GamesViewModel {
    private let games: [Game]
    
    var searchText = ""
    
    var filteredGames: [Game] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !query.isEmpty else {
            return games
        }
        return games.filter {
            $0.title.localizedStandardContains(query)
        }
    }
    
    init (games: [Game]) {
        self.games = games
    }
}

