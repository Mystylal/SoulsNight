//
//  AchievementDetailsView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 19.12.2026.
//

import SwiftUI

struct AchievementDetailsView: View {
    let achievement: Achievement
    let appID: String
    @State var viewModel: AchievementDetailsViewModel
    var body: some View {
        ScrollView {
            VStack(spacing: AppSpacing.large) {
                achievementIcon
                
                Text(achievement.name)
                    .font(AppFonts.title)
                    .foregroundStyle(AppColors.primaryText)
                    .multilineTextAlignment(.center)

                if !achievement.description.isEmpty{
                    Text(achievement.description)
                        .font(AppFonts.body)
                        .foregroundStyle(AppColors.secondaryText)
                        .multilineTextAlignment(.center)
                }

                achievementInfo
                hintSection
                
            }
            .padding(AppSpacing.large)
        }
        .background(AppColors.background)
        .task {await viewModel.loadHint(appID: appID, achievementID: achievement.id)}
    }

    private var achievementIcon: some View {
        AsyncImage(url:achievement.icon) {image in
            image
                .resizable()
                .scaledToFit()
        } placeholder: {
            Image(systemName:"trophy")
                .foregroundStyle(AppColors.secondaryText)
        }
        .frame(width: 100, height: 100)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.medium))
    }

    private var achievementInfo: some View {
        VStack(spacing: AppSpacing.medium) {
            LabeledContent(
                "Статус",
                value:achievement.achieved ? "Получено" : "Не получено"
            )

            if let rarity = achievement.rarity {
                LabeledContent("Редкость") {
                    Text("\(rarity,specifier:"%.1f")%")
                }
            }
        }
        .font(AppFonts.body)
        .padding(AppSpacing.large)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.large))
    }
    
    @ViewBuilder
    private var hintSection: some View {
        switch viewModel.state {
        case .initial, .loading:
            ProgressView()
                .tint(AppColors.accent)
        case .loaded(let hint):
            VStack(alignment: .leading, spacing: AppSpacing.medium) {
                Label("Как получить", systemImage: "lightbulb")
                    .font(AppFonts.headline)
                    .foregroundStyle(AppColors.accent)
                Text(hint.text)
                    .font(AppFonts.body)
                    .foregroundStyle(AppColors.primaryText)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(AppSpacing.large)
            .background(AppColors.surface)
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.large))
        case .empty:
            EmptyView()
        case .failure(let message):
            Text(message)
                .font(AppFonts.caption)
                .foregroundStyle(AppColors.accent)
            
        }
    }
}
