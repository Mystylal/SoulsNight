//
//  InfoView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct GamesView: View {
    @Bindable var viewModel: GamesViewModel
    var titleOn: Bool
    var rowHeight: Double
    var body: some View {
        NavigationView {
            List(viewModel.filteredGames) { game in
                NavigationLink {
                    GameDetailsView(game: game)
                } label: {
                    GameRow(game: game, rowHeight: rowHeight)
                }
                .listRowBackground(Color.clear)
                .listRowSeparatorTint(AppColors.divider)
                .alignmentGuide(.listRowSeparatorLeading) { _ in 0
                }
                .listRowInsets(EdgeInsets(top: AppSpacing.small, leading: AppSpacing.large, bottom: AppSpacing.small, trailing: AppSpacing.large))
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(AppColors.background)
            .overlay {
                if viewModel.filteredGames.isEmpty {
                    ContentUnavailableView.search(text: viewModel.searchText)
                }
            }
            .navigationTitle(titleOn ? "SoulsNight" : "")
            .searchable(text: $viewModel.searchText,
                        prompt: "Поиск игр")
        }
    }
}

#Preview {
    GamesView(viewModel: GamesViewModel(games: gameData),titleOn: true, rowHeight: 84)
}
