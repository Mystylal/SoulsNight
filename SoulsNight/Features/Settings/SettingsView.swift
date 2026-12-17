//
//  SettingsView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 27.11.2026.
//

import SwiftUI

struct SettingsView: View {
    @Bindable var viewModel: SettingsViewModel
    @State private var showUnlinkAlert = false
    @Environment(SessionViewModel.self) private var sessionViewModel
    @AppStorage("appTheme") private var appTheme: AppTheme = .system
    private var appVersion: String { Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "-" }
    var body: some View {
       NavigationStack{
            Form {
                steamSection
                appearanceSection
                aboutSection
                accountSection
            }
            .scrollContentBackground(.hidden)
            .background(AppColors.background)
            .navigationTitle("Настройки")
            .alert("Отвязать Steam?", isPresented: $showUnlinkAlert) {
                Button("Отмена", role: .cancel) {}
                Button("Отвязать", role: .destructive) {
                    Task {
                        await viewModel.deleteSteamID()
                    }
                }
            } message: {
                Text("Для отслеживания достижений потребуется повторнно указать Steam ID.")
            }
            .task {
                if viewModel.state == .initial {
                    await viewModel.loadSteamID()
                }
            }
        }
    }
    
    private var steamSection: some View {
        Section {
            if viewModel.state == .loading {
                ProgressView()
            } else if let steamID = viewModel.savedSteamID {
                Label(steamID, systemImage: "gamecontroller")
                Button("Отвязать Steam", role: .destructive) {
                    showUnlinkAlert = true
                }
            } else {
                HStack {
                    Image(systemName: "gamecontroller")
                        .foregroundStyle(AppColors.secondaryText)
                    TextField("Steam ID", text: $viewModel.steamID)
                        .keyboardType(.numberPad)
                }
                Button("Сохранить") {
                    Task {
                        await viewModel.saveSteamID()
                    }
                }
                .disabled(viewModel.steamID.isEmpty)
            }
            
            if case .failure(let message) = viewModel.state {
                Text(message)
                    .font(AppFonts.caption)
                    .foregroundStyle(AppColors.accent)
            }
        } header: {
            Text("Steam")
        } footer: {
            if viewModel.savedSteamID == nil {
                Text("Введите 17-значный Steam ID для отслеживания достижений.")
            } else {
                Text("Steam ID сохранен.")
            }
        }
        .disabled(viewModel.state == .loading)
        .listRowBackground(AppColors.surface)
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
    SettingsView(viewModel: SettingsViewModel(authService: AuthService(), userService: UserService()))
        .environment(SessionViewModel(authService: AuthService()))
}
