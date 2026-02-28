//
//  Address.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

struct Address: Codable {
    var country: String
    var countryIsoCode: String?
    var city: String
    var area: String
    var street: String
    var streetNumber: String
}
