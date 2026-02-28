//
//  EventPricesViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import Foundation

extension EventPricesView{
    
    @Observable
    class EventPricesViewModel{
        private var api_fetchEventPrices = URLComponents(string: "\(URLs.backend)/api/Club/EventPricePage")!
        
        let eventId: String
        var eventPrices: EventPrices?
        var isLoading = false
        
        init(eventId: String){
            self.eventId = eventId
        }
        
        private func fetch() async throws -> EventPrices {
            api_fetchEventPrices.queryItems = [
                URLQueryItem(name: "eventId", value: self.eventId)
            ]

            var req = URLRequest(url: api_fetchEventPrices.url!)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(EventPrices.self, from: data)
            
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadEventPrices() async throws -> Void {
            guard (isLoading == false) else { return }
            
            self.isLoading = true
            self.eventPrices = try await fetch()
            self.isLoading = false
        }
    }
}
