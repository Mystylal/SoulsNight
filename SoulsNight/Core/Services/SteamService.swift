//
//  SteamService.swift
//  SoulsNight
//
//  Created by Mysty Mystylal on 13.12.2026.
//

import Foundation

protocol SteamServiceProtocol {
    func fetchAchievements(steamID: String, appID: String) async throws -> GameAchievements
}

final class SteamService: SteamServiceProtocol {
    private let networkClient: NetworkClientProtocol
    private let authService: AuthServiceProtocol
    private let baseURL: URL
    
    init (networkClient: NetworkClientProtocol,authService: AuthServiceProtocol ,baseURL: URL) {
        self.networkClient = networkClient
        self.authService = authService
        self.baseURL = baseURL
    }
    
    func fetchAchievements(steamID: String, appID: String) async throws -> GameAchievements {
        guard var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false) else {
            throw NetworkError.invalidURL
        }
        
        components.queryItems = [
            URLQueryItem(name: "steamId", value: steamID),
            URLQueryItem(name: "appId", value: appID)
        ]
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        let token = try await authService.fetchIdToken()
        
        var request = URLRequest(url: url)
        request.setValue(token, forHTTPHeaderField: "X-Firebase-Token")
        return try await networkClient.fetch(request)
    }
}
