//
//  ContentView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var gamesViewModel = GamesViewModel(games: gameData)
    var body: some View {
        TabView {
            GamesView(viewModel: gamesViewModel)
                .tabItem {
                    Label("Игры", systemImage: "gamecontroller")
                }
            SettingsView()
                .tabItem {
                    Label("Настройки", systemImage: "gearshape")
                }
        }
        .tint(AppColors.accent)
    }
}

#Preview {
    ContentView()
}
