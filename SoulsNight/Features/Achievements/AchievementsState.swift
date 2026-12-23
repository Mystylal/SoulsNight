//
//  AchievementsState.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 18.12.2026.
//

import Foundation

enum AchievementsState {
    case initial
    case loading
    case loaded(GameAchievements)
    case steamNotLinked
    case failure(String)
}
