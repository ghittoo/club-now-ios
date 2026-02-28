//
//  EventRecapView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 06/09/25.
//

import SwiftUI

struct EventRecapView: View {
    @State private var showDescriptionSheet = false
    
    let image: String
    let name: String
    let date: String
    let clubName: String
    let city: String
    let rating: Double
    let description: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0){
            ImageBlurBgView(
                imageUrl: image
            )
            
            VStack(alignment: .leading){
                HStack{
                    Text(name).fontWeight(.semibold)
                    Spacer()
                    Text(ratingFormatter(rating))
                        .foregroundStyle(.secondary)
                        .font(.callout)
                }
            
                Text(dateFormatter(date))
                    .foregroundStyle(.secondary)
                    .font(.callout)
                
                Text("\(clubName), \(city)")
                    .foregroundStyle(.secondary)
                    .font(.callout)

            }
            .padding(.vertical)
            .padding(.horizontal, 16)
        }
        
        Button{
            showDescriptionSheet = true
            
        } label: {
            Label("Learn more", systemImage: "plus")
                .padding(.horizontal, 16)
        }
        .sheet(isPresented: $showDescriptionSheet){
            TextSheetView(
                title: "Description",
                text: description,
            )
        }

    }
}

#Preview {
    EventRecapView(
        image: "https://kitchen.club-now.com/Events/CygSn1RT8DEhKAvm9txR/JOPCgLduTBMF0qi6upP7.webp",
        name: "Festa nel castello",
        date: "2025-12-5",
        clubName: "Blue riviera",
        city: "Cannes",
        rating: 4.15,
        description: "Festa nello storico castello della città"
    )
}
