//
//  SettingsView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Binding var titleOn: Bool
    @Binding var rowHeight: Double
    @State private var isChanging = false
    var body: some View {
       NavigationView {
            Form {
                Section("Оформление") {
                    Picker("Тема", selection: .constant("Системная")) {
                        Text("Системная").tag("Системная")
                        Text("Светлая").tag("Светлая")
                        Text("Темная").tag("Темная")
                    }
                    Text(colorScheme == .dark ? "Dark Theme enabled" : "Light Theme enabled")
                    
                    Toggle("Показывать обложки", isOn: .constant(true))
                }
                Section("Высоты строки") {
                    
                    Toggle("Показывать заголовок", isOn: $titleOn)
                    if titleOn {
                        Text("Navigation title enabled")
                    }
                    Text("16")
                    Slider(value: $rowHeight, in: 84...114, step: 1) {
                        edit in
                        isChanging = edit
                    }
                        .accessibilityLabel("Высота строки")
                    if isChanging, let post = postData.first {
                        InfoRow(post: post, rowHeight: rowHeight)
                    }
                }
           }
            .navigationTitle(Text("Настройки"))
        }
    }
}

#Preview {
    SettingsView(titleOn: .constant(true), rowHeight: .constant(84))
}
