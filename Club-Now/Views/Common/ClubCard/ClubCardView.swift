//
//  ClubCard.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/08/25.
//

import SwiftUI

struct ClubCardView: View {
    let data: ClubCard
    
    var body: some View {
        VStack{
            AsyncImage(url: URL(string: data.image)) { image in
                image
                    .resizable()
                    .aspectRatio(1, contentMode: .fill)
                    .cornerRadius(15)
                
            } placeholder: {
                SkeletonElement()
                    .aspectRatio(1, contentMode: .fit)
                    .cornerRadius(15)
            }
            
            VStack(spacing: 5){
                HStack{
                    Text(data.name)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                    Spacer()
                    Text(ratingFormatter(data.rating))
                }
                
                HStack{
                    Text(data.city)
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                
                HStack{
                    Text("From: ")
                        .foregroundStyle(.secondary) +
                    Text(priceFormatter(data.price) + data.currencySymbol)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                    Spacer()
                }
            }
            .padding(.top, 6)
            
        }
        
    }
}


#Preview {
    ClubCardView(data: ClubCard(
        clubId: "NFEIONE421",
        name: "Blue Riviera",
        country: "Italy",
        city: "Rome",
        rating: 4.88,
        price: 15.000,
        currencySymbol: "€",
        image: "https://images.unsplash.com/photo-1503756234508-e32369269deb?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fHNlYXxlbnwwfHwwfHx8MA%3D%3D"
    ))
}
