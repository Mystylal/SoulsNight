//
//  GameCard.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 22.12.2026.
//

import SwiftUI

struct GameCard: View {
    let game: Game
    var body: some View {
        VStack(alignment: .leading,spacing: AppSpacing.small) {
            Rectangle()
                .fill(AppColors.surface)
                .aspectRatio(3.0 / 4.0, contentMode: .fit)
                .overlay {
                    Image(game.imageName)
                        .resizable()
                        .scaledToFill()
                        .allowsHitTesting(false)
                }
                .clipShape(RoundedRectangle(cornerRadius: AppRadius.large))
            
            GameInfoView(game: game)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    GameCard(game: gameData[0])
        .frame(width:220)
        .padding()
}
