//
//  InfoView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct GamesView: View {
    @Bindable var viewModel: GamesViewModel
    @Environment(\.horizontalSizeClass) private var sizeClass

    private let columns = [
        GridItem(.adaptive(minimum: 220), spacing: AppSpacing.large, alignment: .top)
    ]
    var body: some View {
        let games = viewModel.filteredGames
        NavigationStack {
            Group {
                if sizeClass == .regular && UIDevice.current.userInterfaceIdiom == .pad {
                    gamesGrid(games)
                } else {
                    gameList(games)
                }
            }
            .background(AppColors.background)
            .overlay {
                if games.isEmpty {
                    ContentUnavailableView.search(text: viewModel.searchText)
                }
            }
            .navigationTitle("SoulsNight")
            .searchable(
                text: $viewModel.searchText,
                prompt: "Поиск игр")
        }
    }

    private func gameList(_ games: [Game]) -> some View {
        List(games) { game in
            NavigationLink {
                GameDetailsView(game: game)
            } label: {
                GameRow(game: game)
            }
            .listRowBackground(Color.clear)
            .listRowSeparatorTint(AppColors.divider)
            .alignmentGuide(.listRowSeparatorLeading) { _ in 0
            }
            .listRowInsets(
                EdgeInsets(
                    top: AppSpacing.small, leading: AppSpacing.large, bottom: AppSpacing.small,
                    trailing: AppSpacing.large))
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }

    private func gamesGrid(_ games: [Game]) -> some View {
        ScrollView {
            LazyVGrid(
                columns: columns, alignment: .leading, spacing: AppSpacing.xLarge
            ) {
                ForEach(games) { game in
                    NavigationLink {
                        GameDetailsView(game: game)
                    } label: {
                        GameCard(game: game)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(AppSpacing.large)
        }
    }
}

#Preview {
    GamesView(viewModel: GamesViewModel(games: gameData))
}
