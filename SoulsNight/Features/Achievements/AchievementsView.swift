//
//  AchievementsView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 18.12.2026.
//

import SwiftUI

struct AchievementsView: View {
    @State var viewModel: AchievementsViewModel
    @State private var selectedAchievement: Achievement?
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
                        Button{
                            selectedAchievement = achievement
                        } label: {
                            AchievementRow(achievement: achievement)
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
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
        .sheet(item: $selectedAchievement) { achievement in
            AchievementDetailsView(achievement: achievement,appID: appID,viewModel: AchievementDetailsViewModel(hintService: HintService()))
                .presentationDetents([.medium,.large])
                .presentationDragIndicator(.visible)
        }
        .task{
            await viewModel.loadAchievements(appID: appID)
        }
    }
}
