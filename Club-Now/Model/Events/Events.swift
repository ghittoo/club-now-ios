//
//  Events.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 04/09/25.
//

struct Events: Codable {
    let clubId: String
    let name: String
    let countryIsoCode: String
    let city: String
    let street: String
    let streetNumber: String
    let ratings: Ratings
    var events: [EventCard]
}
