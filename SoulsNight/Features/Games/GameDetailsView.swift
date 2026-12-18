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
                
                if let appID = game.steamAppID, let url = APIConfig.steamURL {
                    NavigationLink{
                        AchievementsView(
                            viewModel: makeAchievementsViewModel(url: url) , appID: appID
                        )
                    } label: {
                        Label("Достижения", systemImage: "trophy.fill")
                            .font(AppFonts.button)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(AppColors.accent)
                    .controlSize(.large)
                }
            }
            .padding(16)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func makeAchievementsViewModel(url: URL) -> AchievementsViewModel {
            let authService = AuthService()
            let userService = UserService()
            
            let steamService = SteamService(
                networkClient: NetworkClient(),
                authService: authService,
                baseURL: url
            )
            
            return AchievementsViewModel(authService: authService, userService: userService, steamService: steamService)
    }
}

