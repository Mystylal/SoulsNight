//
//  SettingsState.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 17.12.2026.
//

import Foundation

enum SettingsState: Equatable {
    case initial
    case loading
    case loaded
    case saved
    case deleted
    case failure(String)
}
