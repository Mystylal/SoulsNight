//
//  ContentView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var gamesViewModel = GamesViewModel(games: gameData)
    @State private var settingsViewModel = SettingsViewModel(authService: AuthService(), userService: UserService())
    var body: some View {
        TabView {
            GamesView(viewModel: gamesViewModel)
                .tabItem {
                    Label("Игры", systemImage: "gamecontroller")
                }
            SettingsView(viewModel: settingsViewModel)
                .tabItem {
                    Label("Настройки", systemImage: "gearshape")
                }
        }
        .tint(AppColors.accent)
    }
}

#Preview {
    ContentView()
        .environment(SessionViewModel(authService: AuthService()))
}
