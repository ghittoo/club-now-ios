//
//  EventCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 04/09/25.
//

import SwiftUI

struct EventCardView: View {
    let data: EventCard
    
    var body: some View {
        VStack(spacing: 0){
            ImageBlurBgView(imageUrl: data.image)
            
            HStack(){
                VStack(alignment: .leading){
                    Text(data.name)
                        .fontWeight(.semibold)
                    
                    Text(dateFormatter(data.date))
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
            }
            .padding(.vertical)
            .padding(.horizontal, 16)
        }
        
        NavigationLink(value: NavDestinations.EventPrices(eventId: data.eventId)){
            Text("More info").foregroundStyle(.secondary)
        }
        .padding(.vertical)
        .padding(.horizontal, 16)
    }
}

#Preview {
    let data = EventCard(
        eventId: "fnowienfw",
        name: "Festa nel castello",
        date: "2025-11-10",
        image: "https://kitchen.club-now.com/Events/CygSn1RT8DEhKAvm9txR/JOPCgLduTBMF0qi6upP7.webp"
    )
    
    EventCardView(
        data: data
    )
}
