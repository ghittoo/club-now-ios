//
//  Club.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

struct Club: Codable {
    var clubId: String
    var name: String
    var images: [String]
    var address: Address
    var prices: [Price]
    var maps: Map
    var featuredEvent: FeaturedEvent?
    var openings: Opening
    var musicGenres: [String]
    var dressCode: String
    var services: [Service]
    var description: String
    var ratings: Ratings
    var reviews: [Review]
    var userReview: Review?
    var hasMoreReviewsToLoad: Bool
    var isFavorite: Bool?
}
