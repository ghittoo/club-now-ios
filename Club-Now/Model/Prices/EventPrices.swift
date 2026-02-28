//
//  EventPrices.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import Foundation

struct EventPrices: Codable{
    let image: String
    let name: String
    let date: String
    let clubName: String
    let city: String
    let rating: Double
    let description: String
    let prices: [PriceCard]
}
