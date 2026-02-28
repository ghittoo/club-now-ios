//
//  EventPageViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 04/09/25.
//

import Foundation

extension EventsPage {
        
    @Observable
    class EventsPageViewModel {
        /**
         In the webapp this api endpoint also returns informations about the club itself for seo optimization, here they are useless but the model is the same just in case it is needed in the future.
         */
        private let api_postGetEvents = URL(string: "\(URLs.backend)/api/Club/MoreEvents")!

        private let clubId: String
        var events: [EventCard] = []
        var isLoading = false
        var noMoreEventsToLoad = false

        init(clubId: String) {
            self.clubId = clubId
        }
        
        private func fetch() async throws -> Events? {
            var req = URLRequest(url: api_postGetEvents)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(getPayload())
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(Events.self, from: data)
                
            } else if httpResponse?.statusCode == 204 {
                return nil
                
            } else if httpResponse?.statusCode == 404 {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadMoreEvents() async throws -> Void{
            guard !isLoading && !noMoreEventsToLoad else { return }
            
            isLoading = true
            
            if let fetchedEvents = try await fetch(){
                self.events.append(contentsOf: fetchedEvents.events)
                
                if fetchedEvents.events.count < ElementsPerFetch.eventCard{
                    noMoreEventsToLoad = true
                }
                
            } else {
                noMoreEventsToLoad = true
            }
            
            isLoading = false
        }
        
        private func getPayload() -> Payload {
            return Payload(
                clubId: self.clubId,
                loadedEvents: self.events.map { $0.eventId }
            )
        }
        
        private struct Payload: Codable {
            let clubId: String
            let loadedEvents: [String]
        }
    }
    
}
