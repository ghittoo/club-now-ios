//
//  ReviewsViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 28/08/25.
//

import Foundation

extension ReviewsView{
    
    @Observable
    class ReviewsViewModel{
        private let api_loadMoreReviews = URL(string: "\(URLs.backend)/api/Club/MoreReviews")!
        
        var isLoading = false
        
        let clubId: String
        var reviews: [Review]
        var hasMoreReviews: Bool
        var userReview: Review?
        var hasUserReview: Bool
        
        init(clubId: String, reviews: [Review], hasMoreReviews: Bool, userReview: Review?) {
            self.clubId = clubId
            self.reviews = reviews
            self.hasMoreReviews = hasMoreReviews
            self.userReview = userReview
            self.hasUserReview = (userReview != nil) ? true : false
        }
        
        private func fetch() async throws -> MoreReviews {
            var req = URLRequest(url: api_loadMoreReviews)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = convertToJson(getPayload())

            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse

            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(MoreReviews.self, from: data)
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadMoreReviews() async throws -> Void {
            guard (isLoading == false) else { return }

            isLoading = true
            
            let moreReviews = try await fetch()
            self.reviews.append(contentsOf: moreReviews.reviews)
            self.hasMoreReviews = moreReviews.hasMoreReviewsToLoad
            
            isLoading = false
        }
        
        private func getPayload() -> Payload {
            var loadedReviews = self.reviews.map { $0.reviewId }
            
            if let reviewId = self.userReview?.reviewId {
                loadedReviews.append(reviewId)
            }
            
            return Payload(
                clubId: self.clubId,
                loadedReviews: loadedReviews
            )
        }
        
        private struct Payload: Codable {
            let clubId: String
            let loadedReviews: [String]
        }
    }
}
