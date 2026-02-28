//
//  PriceCard.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import Foundation

struct PriceCard: Codable, Identifiable{
    let accessType: String
    let currencySymbol: String
    let pricePerPerson: Double
    let womenDiscountPrice: Double?
    let minParticipants: Int
    let maxParticipants: Int
    let additionalInfo: String
    
    var id: UUID { UUID() }
}
