//
//  ManageReviewCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 30/08/25.
//

import SwiftUI

struct ManageReviewCardView: View {
    @State private var showReviewSheet = false
    @State private var manageReviewCardViewModel: ManageReviewCardViewModel
    
    init(
        clubId: String,
        image: String?,
        name: String,
        date: String,
        rating: Int,
        review: String?,
        onDelete: @escaping () -> Void,
    ){
        self.manageReviewCardViewModel = ManageReviewCardViewModel(
            clubId: clubId,
            image: image,
            name: name,
            date: date,
            rating: rating,
            review: review,
            onDelete: onDelete,
        )
    }
    
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                if let imageUrl = manageReviewCardViewModel.image {
                    AsyncImage(url: URL(string: imageUrl)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 48, height: 48)
                            .cornerRadius(25)
                            .clipped()
                        
                    } placeholder: {
                        SkeletonElement()
                            .scaledToFill()
                            .frame(width: 48, height: 48)
                            .cornerRadius(25)
                            .clipped()
                    }
                    
                } else {
                    Image("default-user-picture-placeholder")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 48, height: 48)
                        .cornerRadius(25)
                        .clipped()
                }
                
                VStack(alignment: .leading, spacing: 4){
                    Text("\(manageReviewCardViewModel.name)").fontWeight(.semibold)
                    
                    HStack{
                        Text(String(repeating: "★", count: manageReviewCardViewModel.rating)) +
                        Text(String(repeating: "★", count: 5 - manageReviewCardViewModel.rating)).foregroundStyle(Color.gray) +
                        Text(" ⋅ ") +
                        Text(isoDateFormatter(manageReviewCardViewModel.date))
                    }
                    .font(.caption2)
                }
                
            }
            
            if let review = manageReviewCardViewModel.review {
                Text(review)
                    .foregroundStyle(.secondary)
                    .font(.callout)
            }
        }
        
        HStack{
            Spacer()
            
            Button{
                showReviewSheet = true
            } label: {
                Label("Edit", systemImage: "square.and.pencil").frame(maxWidth: .infinity)
            }
            .foregroundStyle(Color.blue)
            .sheet(isPresented: $showReviewSheet){
                WriteAReviewView(
                    clubId: manageReviewCardViewModel.clubId,
                    rating: manageReviewCardViewModel.rating,
                    review: manageReviewCardViewModel.review,
                    onSubmit: { (rating, review) in
                        manageReviewCardViewModel.rating = rating
                        manageReviewCardViewModel.review = review
                    }
                )
                .interactiveDismissDisabled(true)
            }
            
            Spacer()
            
            Button{
                Task {
                    try await manageReviewCardViewModel.deleteReview()
                }
            } label: {
                if manageReviewCardViewModel.isLoading == true {
                    ProgressView().frame(maxWidth: .infinity)
                } else {
                    Label("Delete", systemImage: "trash").frame(maxWidth: .infinity)
                }
            }
            .foregroundStyle(Color.red)
            
            Spacer()
        }
        .buttonStyle(.plain)
        .alert("Error", isPresented: $manageReviewCardViewModel.showErrorBanner){
            Button("Ok") { manageReviewCardViewModel.hideError() }
            
        } message: {
            if let errorMessage = manageReviewCardViewModel.errorMessage{
                Text(errorMessage)
            }
        }
    }
}

#Preview {    
    ManageReviewCardView(
        clubId: "4bf2BgdZmZ3GoOHgFWiy",
        image: "https://kitchen.club-now.com/Users/iSwYPVLSazuNmH9YVxbG/Hf8yGH2dvqXFyUXOxXgr.webp",
        name: "Michele Ghittoni",
        date: "2012-12-13T22:30:45.8776547Z",
        rating: 4,
        review: "Buon mix tra location, musica e clientela. Forse un po’ affollato nei weekend, ma il servizio è veloce e l’ambiente sicuro. Consigliato per gruppi di amici.",
        onDelete: { },
    )
}
