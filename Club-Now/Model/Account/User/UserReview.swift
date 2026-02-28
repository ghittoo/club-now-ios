//
//  UserReview.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

struct UserReview: Codable, Equatable{
    let clubId: String
    let image: String
    let name: String
    let date: String
    let rating: Int
    let review: String?
}
