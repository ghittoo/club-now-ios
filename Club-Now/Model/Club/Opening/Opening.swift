//
//  Opening.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

struct Opening: Codable {
    var hours: [Hours]
    var season: Season
    var temporaryClosure: TemporaryClosure?
    var serverDate: String
}
