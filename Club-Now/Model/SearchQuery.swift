//
//  SearchQuery.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/08/25.
//

import Foundation

struct SearchQuery: Codable, Hashable {
    var city: String
    var country: String?
    var name: String?
    var date: Date?
    
    static func createEmpty() -> SearchQuery {
        return SearchQuery(
            city: "",
            country: "",
            name: "",
            date: Date(),
        );
    }
}
