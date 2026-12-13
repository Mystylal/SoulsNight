//
//  InfoRow.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct GameRow: View {
    let game: Game
    let rowHeight: Double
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
            Spacer(minLength: 0)
                
        }
        .frame(minHeight: CGFloat(rowHeight))
        .padding(.vertical, AppSpacing.xSmall)
    }
}

