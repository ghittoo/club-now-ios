//
//  ClubPageViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

import Foundation

extension ClubPage{

    @Observable
    class ClubPageViewModel{
        private var api_fetchClubData = URLComponents(string: "\(URLs.backend)/api/Club/Club")!
        
        var club: Club? = nil
        var isLoading = false
        private let clubId: String
        
        init(clubId: String){
            self.clubId = clubId;
        }
        
        private func fetch() async throws -> Club {
            api_fetchClubData.queryItems = [
                URLQueryItem(name: "clubId", value: self.clubId)
            ]

            var req = URLRequest(url: api_fetchClubData.url!)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(Club.self, from: data)
            
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadClub() async throws -> Void {
            guard (isLoading == false) else { return }
            
            self.isLoading = true
            self.club = try await fetch()
            self.isLoading = false
        }
        
    }
}
