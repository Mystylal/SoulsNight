//
//  RootView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 16.12.2026.
//

import SwiftUI

struct RootView: View {
    @State private var sessionViewModel = SessionViewModel(authService: AuthService())
    @State private var authViewModel = AuthViewModel(authService: AuthService())
    @AppStorage("appTheme") private var appTheme: AppTheme = .system
    
    var body: some View {
        Group {
            switch sessionViewModel.isAuthenticated {
            case nil:
                loadingView
            case true:
                ContentView()
                    .environment(sessionViewModel)
                    .onAppear {
                        authViewModel.resetForm()
                        authViewModel.email = ""
                    }
            case false:
                AuthView(viewModel: authViewModel)
            }
        }
        .preferredColorScheme(appTheme.colorScheme)
        .onAppear{
            sessionViewModel.observeAuthState()
        }
        .onDisappear{
            sessionViewModel.stopObservingAuthState()
        }
    }
    
    private var loadingView: some View {
        ZStack{
            AppColors.background.ignoresSafeArea()
            
            VStack(spacing: AppSpacing.large){
                Image("SoulsNightLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 280)
                    .accessibilityLabel("SoulsNight")
                
                ProgressView()
                    .tint(AppColors.accent)
            }
        }
    }
        
}

#Preview {
    RootView()
}
