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
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn, rowHeight: rowHeight)
                .tabItem {
                    Label("Игры", systemImage: "gamecontroller")
                }
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "hand.wave")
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
