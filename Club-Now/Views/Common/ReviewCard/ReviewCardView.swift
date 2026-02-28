//
//  ReviewCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 27/08/25.
//

import SwiftUI

struct ReviewCardView: View {
    let review: Review
    
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                if let imageUrl = review.image {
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
                    Text("\(review.name)").fontWeight(.semibold)
                    
                    HStack{
                        Text(String(repeating: "★", count: review.rating)) +
                        Text(String(repeating: "★", count: 5 - review.rating)).foregroundStyle(Color.gray) +
                        Text(" ⋅ ") +
                        Text(isoDateFormatter(review.date))
                    }
                    .font(.caption2)
                }
                
            }
            
            if let text = review.review{
                Text(text)
                    .foregroundStyle(.secondary)
                    .font(.callout)
            }
        }
        
    }
}

#Preview {
    let review = Review(
        reviewId: "nrowgir",
        image: "https://kitchen.club-now.com/Users/iSwYPVLSazuNmH9YVxbG/Hf8yGH2dvqXFyUXOxXgr.webp",
        name: "Michele Ghittoni",
        date: "2025-08-30T22:44:30.4518471Z",
        rating: 4,
        review: "Buon mix tra location, musica e clientela. Forse un po’ affollato nei weekend, ma il servizio è veloce e l’ambiente sicuro. Consigliato per gruppi di amici.",
    )
    
    ReviewCardView(
        review: review
    )
}
