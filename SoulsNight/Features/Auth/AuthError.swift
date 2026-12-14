//
//  AuthError.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 14.12.2026.
//

import Foundation
import FirebaseAuth

enum AuthError {
    static func message(for error: Error) -> String {
        let nsError = error as NSError
        guard nsError.domain == AuthErrors.domain, let errorCode = AuthErrorCode(rawValue: nsError.code) else {
            return "Неизвестная ошибка"
        }
        
        switch errorCode {
        case .invalidEmail:
            return "Некорректный адрес электронный почты"
        case .invalidCredential, .wrongPassword, .userNotFound:
            return "Неверная почта или пароль"
        case .emailAlreadyInUse:
            return "Аккаунт с такой почтой уже существует"
        case .networkError:
            return "Проверьте подключение к интернету"
        case .weakPassword, .passwordDoesNotMeetRequirements:
            return "Пароль не соответствует требованиям безопасности"
        case .userDisabled:
            return "Ваш аккаунт заблокирован"
        case .tooManyRequests:
            return "Слишком много попыток. Попробуйте позже"
        default:
            return "Произошла ошибка авторизации"
        }
    }
}
