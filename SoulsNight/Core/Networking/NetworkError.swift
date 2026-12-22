//
//  NetworkError.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 13.12.2026.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError
    case timeout
    case serverError(Int)
    case noInternetConnection
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Некоректный ответ сервера"
        case .invalidResponse:
            return "Некоректный ответ сервера"
        case .decodingError:
            return "Не удалось обработать данные"
        case .timeout:
            return "Превышено время ожидания ответа"
        case .serverError(let code):
            return "Ошибка сервера. Код \(code)"
        case .noInternetConnection:
            return "Отсутствует подключение к интернету"
        }
    }
}
