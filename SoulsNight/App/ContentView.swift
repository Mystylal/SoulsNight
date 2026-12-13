//
//  ContentView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("titleOn") var titleOn: Bool = true
    @AppStorage("rowHeight") private var rowHeight = 84.0
    @State private var gamesViewModel = GamesViewModel(games: gameData)
    var body: some View {
        TabView {
            GamesView(viewModel: gamesViewModel,titleOn: titleOn, rowHeight: rowHeight)
                .tabItem {
                    Label("Игры", systemImage: "gamecontroller")
                }
            SettingsView(titleOn: $titleOn, rowHeight: $rowHeight)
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
