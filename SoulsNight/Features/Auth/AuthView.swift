//
//  AuthView.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 14.12.2026.
//

import SwiftUI

struct AuthView: View {
    @Bindable var viewModel: AuthViewModel
    @State private var isSignUp = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppSpacing.xLarge) {
                header
                authPicker
                inputFields
                authButton
                authMessage
            }
            .padding(.horizontal, AppSpacing.xLarge)
            .padding(.vertical, AppSpacing.xxLarge)
            .frame(maxWidth: 450)
            .frame(maxWidth: .infinity)
        }
        .background(AppColors.background)
        .foregroundStyle(AppColors.primaryText)
        .tint(AppColors.accent)
        .scrollDismissesKeyboard(.interactively)
    }
    
    private var header: some View {
        VStack(spacing: AppSpacing.medium) {
            Image("SoulsNightLogo")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 280)
                .accessibilityLabel("SoulsNight")
        }
    }
    
    private var authPicker: some View {
        Picker("Авторизация", selection: $isSignUp) {
            Text("Вход").tag(false)
            Text("Регистрация").tag(true)
        }
        .pickerStyle(.segmented)
        .onChange(of: isSignUp) {
            viewModel.resetForm()
        }
        .disabled(viewModel.state == .loading)
    }
    
    private var inputFields: some View {
        VStack(spacing: AppSpacing.large) {
            VStack(spacing: AppSpacing.large){
                HStack(spacing: AppSpacing.medium){
                    Image(systemName: "envelope")
                        .foregroundStyle(AppColors.secondaryText)
                    TextField("Электронная почта", text: $viewModel.email)
                        .keyboardType(.emailAddress)
                        .textContentType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
                Divider()
                
                HStack(spacing: AppSpacing.medium){
                    Image(systemName: "lock")
                        .foregroundStyle(AppColors.secondaryText)
                    SecureField("Пароль", text: $viewModel.password)
                        .textContentType(isSignUp ? .newPassword : .password)
                }
                
                if isSignUp {
                    Divider()
                    
                    HStack(spacing: AppSpacing.medium){
                        Image(systemName: "lock")
                            .foregroundStyle(AppColors.secondaryText)
                        SecureField("Повторите пароль", text: $viewModel.confirmPassword)
                            .textContentType(.newPassword)
                    }
                }
            }
            .padding(AppSpacing.large)
            .background(AppColors.surface)
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.large))
            
            if !isSignUp {
                Button("Забыли пароль?") {
                    Task {
                        await viewModel.resetPassword()
                    }
                }
                .foregroundStyle(AppColors.accent)
                .frame(maxWidth: .infinity, alignment: .center)
            }
        }
        .disabled(viewModel.state == .loading)
        .animation(.easeInOut(duration: 0.25), value: isSignUp)
    }
    
    @ViewBuilder
    private var authMessage: some View {
        switch viewModel.state {
        case .failure(let message):
            Text(message)
                .font(AppFonts.body)
                .foregroundStyle(AppColors.accent)
        case .passwordResetSent:
            Text("Если аккаунт существует, письмо для восстановления пароля")
                .font(AppFonts.body)
                .foregroundStyle(AppColors.secondaryText)
                .multilineTextAlignment(.center)
        default:
            EmptyView()
        }
    }
    
    private var authButton: some View {
        Button{
            Task {
                if isSignUp {
                    await viewModel.signUp()
                } else {
                    await viewModel.signIn()
                }
            }
        } label: {
            Group {
                if viewModel.state == .loading {
                    ProgressView()
                        .tint(AppColors.background)
                } else {
                    Text(isSignUp ? "Создать аккаунт" : "Войти")
                        .font(AppFonts.button)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 50)
            .foregroundStyle(AppColors.background)
            .background(AppColors.accent)
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.large))
        }
        .disabled(viewModel.state == .loading)
    }
}

#Preview {
    AuthView(
        viewModel: AuthViewModel(authService: AuthService())
    )
    .preferredColorScheme(.dark)
}
