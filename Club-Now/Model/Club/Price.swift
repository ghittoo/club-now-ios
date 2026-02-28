//
//  Price.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

import Foundation

struct Price: Codable, Identifiable {
    var accessType: String
    var currencySymbol: String
    var pricePerPerson: Double
    var womenDiscountPrice: Double?
    var minParticipants: Int
    var maxParticipants: Int
    var additionalInfo: String
    
    var id: UUID { UUID() }
}
