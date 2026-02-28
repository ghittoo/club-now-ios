//
//  HomePage-ViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/08/25.
//

import SwiftUI

extension SearchResults{
    
    @Observable
    class SearchResultsViewModel{
        private let api_postGetClubs = URL(string:"\(URLs.backend)/api/Club/HomeClubs/Search")!
        
        var searchQuery: SearchQuery
        var clubs: [ClubCard] = []
        var isLoading = false
        var noMoreClubsToLoad = false
        
        init(searchQuery: SearchQuery) {
            self.searchQuery = searchQuery
        }
        
        func fetchClubs() async throws -> [ClubCard] {
            var req = URLRequest(url: api_postGetClubs)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = convertToJson(getPayload())

            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 204 {
                return []
                
            } else if httpResponse?.statusCode == 200 {
                let decodedClubs = try JSONDecoder().decode([ClubCard].self, from: data)
                return decodedClubs
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadMoreClubs() async throws -> Void {
            guard !isLoading && !noMoreClubsToLoad else { return }
            isLoading = true
            
            let fetchedClubs = try await fetchClubs()
            clubs.append(contentsOf: fetchedClubs)

            if fetchedClubs.count < ElementsPerFetch.clubCard{
                noMoreClubsToLoad = true
            }

            isLoading = false
        }
        
        func searchQueryToString() -> String {
            var components: [String] = []
            
            if searchQuery.city != "" {
                components.append(searchQuery.city)
            }
            if let country = searchQuery.country, country != "" {
                components.append(country)
            }
            if let name = searchQuery.name, name != "" {
                components.append(name)
            }
            if let date = searchQuery.date {
                let formatter = DateFormatter()
                formatter.dateStyle = .short
                formatter.timeStyle = .none
                let dateString = formatter.string(from: date)
                
                components.append("\(dateString)")
            }
            
            return "Results for: " + components.joined(separator: ", ")
        }
        
        private func getPayload() -> Payload {
            return Payload(
                searchQuery: self.searchQuery,
                loadedClubs: (self.clubs.count == 0) ? [] : self.clubs.map { $0.clubId }
            )
        }
        
        private struct Payload: Codable{
            let searchQuery: SearchQuery
            let loadedClubs: [String]
        }
    }
}
