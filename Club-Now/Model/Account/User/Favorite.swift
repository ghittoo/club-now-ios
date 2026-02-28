//
//  Favorite.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import Foundation

struct Favorite: Codable, Equatable{
    let clubId: String
    let image: String
    let name: String
    let city: String
    let country: String
    let rating: Double
}
