//
//  Review.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

struct Review: Codable, Hashable {
    let reviewId: String
    let image: String?
    let name: String
    var date: String
    var rating: Int
    var review: String?
}
