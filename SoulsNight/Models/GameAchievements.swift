//
//  GameAchievements.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 13.12.2026.
//

import Foundation

struct GameAchievements: Decodable {
    let gameName: String
    let appId: String
    let total: Int
    let unlocked: Int
    let remaining: Int
    let progress: Int
    let achievements: [Achievement]
}
