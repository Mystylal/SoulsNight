//
//  InfoRow.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct GameRow: View {
    let game: Game
    var body: some View {
        HStack (spacing: AppSpacing.medium) {
            Image(game.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 72, height: 100)
                .clipShape(RoundedRectangle(cornerRadius: AppRadius.small))
                .overlay {
                    RoundedRectangle(cornerRadius: AppRadius.small)
                        .stroke(AppColors.divider, lineWidth: 0.5)
                }
            GameInfoView(game: game)
            Spacer(minLength: 0)
                
        }
        .padding(.vertical, AppSpacing.xSmall)
    }
}

