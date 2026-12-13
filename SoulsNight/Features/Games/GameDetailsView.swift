//
//  InfoDetails.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct GameDetailsView: View {
    let game: Game
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image(game.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 360)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .frame(maxWidth: .infinity)
                
                Text(game.title)
                    .font(.title.bold())
                
                Text(game.description)
                    
            }
            .padding(16)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

