//
//  AchievementProgressView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 18.12.2026.
//

import SwiftUI

struct AchievementProgressView: View {
    let data: GameAchievements
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.medium){
            HStack{
                Text(data.gameName)
                    .font(AppFonts.subtitle)
                    .foregroundStyle(AppColors.primaryText)
                
                Spacer()
                Text("\(data.progress)%")
                    .font(AppFonts.statistics)
                    .foregroundStyle(AppColors.accent)
            }
            ProgressView(value: Double(data.progress), total: 100)
                .tint(AppColors.accent)
            
            HStack{
                Text("Получено \(data.unlocked) из \(data.total)")
                Spacer()
                Text("Осталось \(data.remaining)")
            }
            .font(AppFonts.caption)
            .foregroundStyle(AppColors.secondaryText)
        }
        .padding(AppSpacing.large)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.large))
    }
}


