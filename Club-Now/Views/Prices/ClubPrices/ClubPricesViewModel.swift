//
//  EventPricesViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import Foundation

extension ClubPricesView{
    
    @Observable
    class ClubPricesViewModel{
        private var api_fetchClubPrices = URLComponents(string: "\(URLs.backend)/api/Club/ClubPricePage")!
        
        let clubId: String
        var clubPrices: ClubPrices?
        var isLoading = false
        
        init(clubId: String){
            self.clubId = clubId
        }
        
        private func fetch() async throws -> ClubPrices {
            api_fetchClubPrices.queryItems = [
                URLQueryItem(name: "clubId", value: self.clubId)
            ]

            var req = URLRequest(url: api_fetchClubPrices.url!)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(ClubPrices.self, from: data)
            
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadEventPrices() async throws -> Void {
            guard (isLoading == false) else { return }
            
            self.isLoading = true
            self.clubPrices = try await fetch()
            self.isLoading = false
        }
    }
}
