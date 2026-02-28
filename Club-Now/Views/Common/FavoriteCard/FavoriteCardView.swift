//
//  FavoriteCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import SwiftUI

struct FavoriteCardView: View{
    let data: Favorite
    let deleteAction: () async -> Void
    
    var body: some View {
        VStack(spacing: 0){
            ImageBlurBgView(imageUrl: data.image)
            
            VStack(alignment: .leading){
                HStack{
                    Text(data.name)
                        .fontWeight(.semibold)
                    
                    Spacer()
                    
                    Text(ratingFormatter(data.rating))
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
                
                Text("\(data.city), \(data.country)")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical)
            .padding(.horizontal, 16)
        }
        
        Button{
            Task { await deleteAction() }
        } label: {
            Label("Delete from favorites", systemImage: "heart.fill")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.red)
        }
    }
}

#Preview {
    let data = Favorite(
        clubId: "nroie",
        image: "https://kitchen.club-now.com/Clubs/4bf2BgdZmZ3GoOHgFWiy/4kVvDGXnRyiJ0ZeS5vAH.webp",
        name: "Blue Riviera",
        city: "Cannes",
        country: "France",
        rating: 3.5,
    )
    
    FavoriteCardView(
        data: data,
        deleteAction: { () async -> Void in
            print("deleted")
        }
    )
}
