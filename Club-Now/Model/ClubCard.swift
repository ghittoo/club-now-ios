//
//  ClubCardModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/08/25.
//

struct ClubCard: Codable, Identifiable, Equatable {
    var clubId: String
    var name: String
    var country: String
    var city: String
    var rating: Double
    var price: Double
    var currencySymbol: String
    var image: String
    
    // For the identifiable protocol
    var id: String { clubId }
}
