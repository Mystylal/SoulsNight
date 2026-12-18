//
//  AchievementRow.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 18.12.2026.
//

import SwiftUI

struct AchievementRow: View {
    let achievement: Achievement
    
    var body: some View {
        HStack(spacing: AppSpacing.medium) {
            achievementIcon
            
            VStack(alignment: .leading, spacing: AppSpacing.xSmall) {
                Text(achievement.name)
                    .font(AppFonts.headline)
                    .foregroundStyle(AppColors.primaryText)
                
                if !achievement.description.isEmpty {
                    Text(achievement.description)
                        .font(AppFonts.caption)
                        .foregroundStyle(AppColors.secondaryText)
                        .lineLimit(2)
                }
            }
            
            Spacer(minLength: 0)
            
            Image(systemName: achievement.achieved ? "checkmark.circle.fill" : "lock.fill")
                .foregroundStyle(achievement.achieved ? AppColors.accent : AppColors.secondaryText)
                .accessibilityLabel(achievement.achieved ? "Получено" : "Не получено")
        }
        .padding(.vertical, AppSpacing.small)
    }
    
    private var achievementIcon: some View {
        AsyncImage(url: achievement.achieved ? achievement.icon : achievement.iconGray) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            RoundedRectangle(cornerRadius: AppRadius.medium)
                .fill(AppColors.surface)
                .overlay {
                    Image(systemName: "trophy")
                        .foregroundStyle(AppColors.secondaryText)
                }
        }
        .frame(width: 56, height: 56)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.medium))
    }
        
}

