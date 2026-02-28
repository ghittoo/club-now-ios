//
//  ClubPrices.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 06/09/25.
//

struct ClubPrices: Codable{
    let image: String
    let clubName: String
    let city: String
    let country: String
    let rating: Double
    let prices: [PriceCard]
}
