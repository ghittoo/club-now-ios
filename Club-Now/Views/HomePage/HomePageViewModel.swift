//
//  HomePage-ViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/08/25.
//

import SwiftUI

extension HomePage{

    @Observable
    class HomePageViewModel{
        private let api_postGetClubs = URL(string: "\(URLs.backend)/api/Club/HomeClubs")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        
        var clubs: [ClubCard] = []
        var noMoreClubsToLoad = false
        
        func fetchClubs() async throws -> [ClubCard]? {
            var req = URLRequest(url: api_postGetClubs)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = convertToJson(getPayload())

            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 204 {
                return nil
                
            } else if httpResponse?.statusCode == 200 {
                let decodedClubs = try JSONDecoder().decode([ClubCard].self, from: data)
                return decodedClubs
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
            
        }
        
        func loadMoreClubs() async throws -> Void{
            guard !isLoading && !noMoreClubsToLoad else { return }
            isLoading = true
            
            do{
                if let fetchedClubs = try await fetchClubs(){
                    clubs.append(contentsOf: fetchedClubs)
                    
                    if fetchedClubs.count < ElementsPerFetch.clubCard{
                        noMoreClubsToLoad = true
                    }
                    
                } else {
                    noMoreClubsToLoad = true
                }
                
            } catch {
                showError(error.localizedDescription)
            }

            isLoading = false
        }
        
        private func getPayload() -> [String] {
            return self.clubs.map { $0.clubId }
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
