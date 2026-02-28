//
//  EventCard.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 04/09/25.
//

struct EventCard: Codable, Identifiable, Hashable {
    let eventId: String
    let name: String
    let date: String
    let image: String
    
    // For the identifiable protocol
    var id: String { eventId }
}
