//
//  SettingsView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct SettingsView: View {
    @Environment(SessionViewModel.self) private var sessionViewModel
    @AppStorage("appTheme") private var appTheme: AppTheme = .system
    private var appVersion: String { Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "-" }
    var body: some View {
       NavigationView {
            Form {
                appearanceSection
                aboutSection
                accountSection
            }
            .scrollContentBackground(.hidden)
            .background(AppColors.background)
            .navigationTitle("Настройки")
        }
    }
    
    private var appearanceSection: some View {
        Section("Оформление"){
            Picker(selection: $appTheme){
                ForEach(AppTheme.allCases, id: \.self) { theme in
                    Text(theme.title)
                        .tag(theme)
                }
            } label: {
                Label("Тема", systemImage: "circle.lefthalf.filled")
            }
        }
        .listRowBackground(AppColors.surface)
    }
    
    private var aboutSection: some View {
        Section("О приложении"){
            LabeledContent{
                Text(appVersion)
                    .foregroundStyle(AppColors.secondaryText)
            } label: {
                Label("Версия", systemImage: "info.circle")
            }
        }
        .listRowBackground(AppColors.surface)
    }
    
    private var accountSection: some View {
        Section{
            Button(role: .destructive) {
                sessionViewModel.signOut()
            } label: {
                Label("Выйти из аккаунта", systemImage: "rectangle.portrait.and.arrow.right")
            }
            if let error = sessionViewModel.errorMessage {
                Text(error)
                    .foregroundStyle(AppColors.accent)
                    
            }
        }
        .listRowBackground(AppColors.surface)
    }
}

#Preview {
    SettingsView()
        .environment(SessionViewModel(authService: AuthService()))
}
