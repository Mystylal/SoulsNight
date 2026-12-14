//
//  AuthState.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 14.12.2026.
//

import Foundation


enum AuthState: Equatable {
    case initial
    case loading
    case authenticated
    case passwordResetSent
    case failure(String)
}

