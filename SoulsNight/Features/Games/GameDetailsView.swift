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
            VStack(spacing: AppSpacing.xLarge) {
                gameCover
                gameHeader
                achievementsButton
                gameDescription
            }
            .frame(maxWidth:600)
            .padding(AppSpacing.large)
            .frame(maxWidth: .infinity)
        }
        .background(AppColors.background)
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
    
    private var gameCover: some View {
        Image(game.imageName)
            .resizable()
            .scaledToFit()
            .frame(maxHeight: 360)
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.large))
            .overlay {
                RoundedRectangle(cornerRadius: AppRadius.large)
                    .stroke(AppColors.divider, lineWidth: 0.5)
            }
    }
    
    private var gameHeader: some View {
        VStack(spacing: AppSpacing.small) {
            Text(game.title)
                .font(AppFonts.largeTitle)
                .foregroundStyle(AppColors.primaryText)
                .multilineTextAlignment(.center)
            
            if game.steamAppID != nil {
                Label("Steam", systemImage: "gamecontroller")
                    .font(AppFonts.body)
                    .foregroundStyle(AppColors.secondaryText)
            }
        }
    }
        
    @ViewBuilder
    private var achievementsButton: some View {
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
            .buttonBorderShape(.roundedRectangle(radius: AppRadius.large))
            .tint(AppColors.accent)
            .controlSize(.large)
        }
    }
    
    private var gameDescription: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium){
            Text("Об игре")
                .font(AppFonts.subtitle)
                .foregroundStyle(AppColors.primaryText)
            
            Text(game.description)
                .font(AppFonts.body)
                .foregroundStyle(AppColors.secondaryText)
                .lineSpacing(AppSpacing.xSmall)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

