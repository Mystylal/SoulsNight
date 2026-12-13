//
//  Achievement.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 13.12.2026.
//

import Foundation

struct Achievement: Decodable, Identifiable {
    let id: String
    let name: String
    let description: String
    let achieved: Bool
    let unlockTime: Int
    let icon: URL?
    let iconGray: URL?
    let hidden: Bool
    let rarity: Double?
}
