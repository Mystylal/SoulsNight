//
//  GameInfoView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 22.12.2026.
//

import SwiftUI

struct GameInfoView: View {
    let game: Game
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(game.title)
                .font(AppFonts.subtitle)
                .foregroundStyle(AppColors.primaryText)
                .lineLimit(2)
            
            if game.steamAppID != nil {
                Label("Steam", systemImage: "gamecontroller")
                    .font(AppFonts.caption)
                    .foregroundStyle(AppColors.secondaryText)
            }
        }
    }
}

#Preview {
    GameInfoView(game: gameData[0])
}
