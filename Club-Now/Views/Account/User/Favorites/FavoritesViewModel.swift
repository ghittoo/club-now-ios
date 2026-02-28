//
//  FavoritesViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import Foundation

extension FavoritesView{
    
    @Observable
    class FavoritesViewModel{
        private let api_getFavorites = URL(string: "\(URLs.backend)/api/Club/Favorites")!
        private let api_deleteFavorite = URL(string: "\(URLs.backend)/api/Account/DeleteFavorite")!

        var isLoading = false
        var hasMoreFavoritesToLoad = true
        var showErrorBanner = false
        var errorMessage: String?
        
        var favorites: [Favorite] = []
        
        private func fetchGetFavorites() async throws -> [Favorite]? {
            var req = URLRequest(url: api_getFavorites)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(favorites.map { $0.clubId })
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse

            if httpResponse?.statusCode == 204 {
                return nil
                
            } else if httpResponse?.statusCode == 200 {
                let decodedData = try JSONDecoder().decode([Favorite].self, from: data)
                return decodedData
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        private func fetchDeleteFavorite(clubId: String) async throws -> Void {
            var req = URLRequest(url: api_deleteFavorite)
            req.httpMethod = "DELETE"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(clubId)
            
            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadFavorites() async -> Void {
            guard !isLoading && hasMoreFavoritesToLoad else { return }
            isLoading = true

            do {
                if let fetchedFavorites = try await fetchGetFavorites(){
                    favorites.append(contentsOf: fetchedFavorites)
                    
                    if fetchedFavorites.count < ElementsPerFetch.favoriteCard{
                        hasMoreFavoritesToLoad = false
                    }
                } else {
                    hasMoreFavoritesToLoad = false
                }
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func deleteFavorite(clubId: String) async -> Void {
            guard !isLoading else { return }
            isLoading = true

            do {
                try await fetchDeleteFavorite(clubId: clubId)
                favorites = favorites.filter { $0.clubId != clubId }
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func showError(_ message: String) -> Void {
            self.errorMessage = message
            self.showErrorBanner = true
        }

        func hideError() -> Void {
            self.errorMessage = nil
            self.showErrorBanner = false
        }
    }
}
