//
//  AppTheme.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 16.12.2026.
//

import SwiftUI

enum AppTheme: String, CaseIterable {
    case system
    case light
    case dark
    
    var title: String {
        switch self {
        case .system:
            return "Системная"
        case .light:
            return "Светлая"
        case .dark:
            return "Тёмная"
        }
    }
    
    var colorScheme: ColorScheme? {
        switch self{
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }
}
