//
//  QuickActionsViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 28/08/25.
//

import Foundation

extension QuickActionsView {
    
    @Observable
    class QuickActionsViewModel{
        private let api_toggleFavorites = URL(string: "\(URLs.backend)/api/Account/ModifyFavorite")!
        
        let clubId: String
        let maps: Map
        var isFavorite: Bool?
        
        var isLoading = false
        
        init(clubId: String, maps: Map, isFavorite: Bool?){
            self.clubId = clubId
            self.maps = maps
            self.isFavorite = isFavorite
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_toggleFavorites)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(getPayload())

            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse

            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }

        /**
         isFavorite is toggled in an optimistic way
         */
        func toggleFavorites() async throws -> Void {
            guard (isLoading == false && isFavorite != nil) else { return }
            
            isLoading = true
            
            isFavorite = !isFavorite!
            try await fetch()
            
            isLoading = false
        }
        
        private func getPayload() -> String {
            return self.clubId
        }
    }
}
