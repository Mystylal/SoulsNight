//
//  AchievementsView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 18.12.2026.
//

import SwiftUI

struct AchievementsView: View {
    @State var viewModel: AchievementsViewModel
    let appID: String
    var body: some View {
        Group {
            switch viewModel.state {
            case .initial, .loading:
                ProgressView()
                    .tint(AppColors.accent)
            case .loaded(let data):
                List {
                    AchievementProgressView(data: data)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        
                    ForEach(data.achievements){achievement in
                        AchievementRow(achievement: achievement)
                            .listRowBackground(Color.clear)
                            .listRowSeparatorTint(AppColors.divider)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            case .steamNotLinked:
                ContentUnavailableView("Steam ID не указан", systemImage: "gamecontroller", description: Text("Укажите Steam ID в настройках")
                )
            case .failure(let message):
                ContentUnavailableView("Ошибка загрузки", systemImage: "exclamationmark.triangle", description: Text(message)
                )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.background)
        .navigationTitle("Достижения")
        .navigationBarTitleDisplayMode(.inline)
        .task{
            await viewModel.loadAchievements(appID: appID)
        }
    }
}
