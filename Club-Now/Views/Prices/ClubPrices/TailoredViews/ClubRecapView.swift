//
//  EventRecapView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 06/09/25.
//

import SwiftUI

struct ClubRecapView: View {
    let image: String
    let clubName: String
    let city: String
    let country: String
    let rating: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0){
            ImageBlurBgView(
                imageUrl: image
            )
            
            VStack(alignment: .leading){
                HStack{
                    Text(clubName).fontWeight(.semibold)
                    Spacer()
                    Text(ratingFormatter(rating))
                        .foregroundStyle(.secondary)
                        .font(.callout)
                }
                
                Text("\(city), \(country)")
                    .foregroundStyle(.secondary)
                    .font(.callout)

            }
            .padding(.vertical)
            .padding(.horizontal, 16)
        }

    }
}

#Preview {
    ClubRecapView(
        image: "https://kitchen.club-now.com/Events/CygSn1RT8DEhKAvm9txR/JOPCgLduTBMF0qi6upP7.webp",
        clubName: "Blue riviera",
        city: "Cannes",
        country: "France",
        rating: 4.15,
    )
}
