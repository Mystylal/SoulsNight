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
                        .padding(.horizontal, 8)
                        
                }
            }
            .overlay {
                if viewModel.filteredGames.isEmpty {
                    ContentUnavailableView.search(text: viewModel.searchText)
                }
            }
            .navigationTitle(titleOn ? "Souls Night" : "")
            .searchable(text: $viewModel.searchText,
                        prompt: "Поиск игр")
        }
    }
}

#Preview {
    GamesView(viewModel: GamesViewModel(games: gameData),titleOn: true, rowHeight: 84)
}
