//
//  ReviewsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 28/08/25.
//

import SwiftUI

struct ReviewsView: View {
    @Environment(AuthManager.self) private var authManager
    @State private var reviewsViewModel: ReviewsViewModel
    @State private var showRatingAndReviewSheet = false
    
    init(clubId: String, reviews: [Review], hasMoreReviews: Bool, userReview: Review?){
        self.reviewsViewModel = ReviewsViewModel(
            clubId: clubId,
            reviews: reviews,
            hasMoreReviews: hasMoreReviews,
            userReview: userReview,
        )
    }
        
    var body: some View {
        if let userReview = reviewsViewModel.userReview {
            ManageReviewCardView(
                clubId: reviewsViewModel.clubId,
                image: userReview.image,
                name: userReview.name,
                date: userReview.date,
                rating: userReview.rating,
                review: userReview.review,
                onDelete: { reviewsViewModel.userReview = nil },
            )
        }
        
        ForEach (reviewsViewModel.reviews, id: \.self) { review in
            Section{
                ReviewCardView(
                    review: review
                )
            }
        }
        
        if reviewsViewModel.hasMoreReviews{
            Section{
                Button{
                    Task{
                        try await reviewsViewModel.loadMoreReviews()
                    }
                } label: {
                    Label("Show more reviews", systemImage: "plus")
                }
            }
        }
        
        if (authManager.accountStatus?.role != 1 && !reviewsViewModel.hasUserReview){
            Section{
                Button{
                    showRatingAndReviewSheet = true
                } label: {
                    Label("Leave a review", systemImage: "star")
                }
            }
            .sheet(isPresented: $showRatingAndReviewSheet){
                WriteAReviewView(
                    clubId: reviewsViewModel.clubId,
                    rating: nil,
                    review: nil,
                    onSubmit: { _, _ in }
                )
                .interactiveDismissDisabled(true)
            }
        }
        
    }
}

#Preview {
    let reviews = [
        Review(
            reviewId: "nrowgir",
            image: "https://kitchen.club-now.com/Users/iSwYPVLSazuNmH9YVxbG/Hf8yGH2dvqXFyUXOxXgr.webp",
            name: "Michele Ghittoni",
            date: "2012-12-13T22:30:45.8776547Z",
            rating: 4,
            review: "Buon mix tra location, musica e clientela. Forse un po’ affollato nei weekend, ma il servizio è veloce e l’ambiente sicuro. Consigliato per gruppi di amici.",
        ),
        Review(
            reviewId: "nwriunogwr",
            image: "https://kitchen.club-now.com/Users/iSwYPVLSazuNmH9YVxbG/Hf8yGH2dvqXFyUXOxXgr.webp",
            name: "Michele De La Ville Ghittoni",
            date: "2012-12-13T22:30:45.8776547Z",
            rating: 5,
            review: "Mi sono divertita un sacco! Tra luci, cocktail e gente super simpatica, il Blue Riviera è il mix perfetto per staccare la spina e godersi la notte!",
        ),
        Review(
            reviewId: "gnorewkg",
            image: "https://kitchen.club-now.com/Users/iSwYPVLSazuNmH9YVxbG/Hf8yGH2dvqXFyUXOxXgr.webp",
            name: "Giorgio Ghittoni",
            date: "2012-12-13T22:30:45.8776547Z",
            rating: 2,
            review: "Durante la mia vacanza in zona, tutti mi hanno consigliato il Blue Riviera. Non ha deluso: ottima accoglienza e musica internazionale!",
        )
    ]
    let userReview = Review(
        reviewId: "gnorewkg",
        image: "https://kitchen.club-now.com/Users/iSwYPVLSazuNmH9YVxbG/Hf8yGH2dvqXFyUXOxXgr.webp",
        name: "Giorgio Ghittoni",
        date: "2012-12-13T22:30:45.8776547Z",
        rating: 2,
        review: "Durante la mia vacanza in zona, tutti mi hanno consigliato il Blue Riviera. Non ha deluso: ottima accoglienza e musica internazionale!",
    )
    let hasMoreReviews = true
    
    ReviewsView(
        clubId: "4bf2BgdZmZ3GoOHgFWiy",
        reviews: reviews,
        hasMoreReviews: hasMoreReviews,
        userReview: userReview,
    )
    .environment(AuthManager())
}
