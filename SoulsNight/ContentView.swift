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
    @AppStorage("bonusUnlocked") private var bonusUnlocked: Bool = false
    
    private var visibleBonus: [Post] {
        bonusUnlocked ? postData + [bonusPost] : postData
    }
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn, rowHeight: rowHeight, posts: visibleBonus)
                .tabItem {
                    Label("Игры", systemImage: "gamecontroller")
                }
            QuizView(bonusUnlocked: $bonusUnlocked)
                .tabItem {
                    Label("Викторина", systemImage: "questionmark.circle")
                }
            SettingsView(titleOn: $titleOn, rowHeight: $rowHeight)
                .tabItem {
                    Label("Настройки", systemImage: "gearshape")
                }
        }
    }
}

#Preview {
    ContentView()
}
