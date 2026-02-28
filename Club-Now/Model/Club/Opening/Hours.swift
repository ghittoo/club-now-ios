//
//  Hours.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

import Foundation

struct Hours: Codable, Identifiable {
    var day: String
    var opening: String?
    var closure: String?
    
    var id = UUID()
    
    enum CodingKeys: String, CodingKey {
        case day
        case opening
        case closure
    }
}
