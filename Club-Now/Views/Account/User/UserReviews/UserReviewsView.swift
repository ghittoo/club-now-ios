//
//  UserReviewsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import SwiftUI

struct UserReviewsView: View {
    @State private var userReviewsViewModel = UserReviewsViewModel()
    
    var body: some View {
        List{
            if userReviewsViewModel.reviews.isEmpty && userReviewsViewModel.isLoading == false {
                VStack(alignment: .leading, spacing: 12) {
                    Text("No reviews left for any club")
                        .fontWeight(.semibold)
                    Text("To leave a rating or a review open a club, scroll down to the rating section and tap the 'Leave a review' button.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
                
            } else {
                ForEach(userReviewsViewModel.reviews, id: \.clubId) { review in
                    Section{
                        ManageReviewCardView(
                            clubId: review.clubId,
                            image: review.image,
                            name: review.name,
                            date: review.date,
                            rating: review.rating,
                            review: review.review,
                            onDelete: {
                                userReviewsViewModel.reviews = userReviewsViewModel.reviews.filter{
                                    $0.clubId != review.clubId
                                }
                            },
                        )
                        .task{
                            //Infinite scroll
                            guard
                                review == userReviewsViewModel.reviews.last &&
                                userReviewsViewModel.isLoading == false &&
                                userReviewsViewModel.hasMoreToLoad == true
                            else { return }
                            
                            await userReviewsViewModel.loadReviews()
                        }
                    }
                }
                
                if userReviewsViewModel.isLoading{
                    SkeletonGroupManageReviewCard()
                }

            }
        }
        .navigationTitle("Reviews")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .task { await userReviewsViewModel.loadReviews() }
        .alert("Error", isPresented: $userReviewsViewModel.showErrorBanner){
            Button("Ok") { userReviewsViewModel.hideError() }
            
        } message: {
            if let errorMessage = userReviewsViewModel.errorMessage{
                Text(errorMessage)
            }
        }
    }
}

#Preview {
    AuthManager.setSessionId("f88930e1-2d72-48e8-b2b1-f3694a20b813")
    
    return UserReviewsView()
}
