//
//  FeaturedEventView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 23/08/25.
//

import SwiftUI

struct FeaturedEventView: View {
    @Binding var path: NavigationPath
    let featuredEvent: FeaturedEvent?
    
    var body: some View {
        if let event = featuredEvent {
            Button {
                path.append(NavDestinations.EventPrices(eventId: event.eventId))
                
            } label: {
                VStack(alignment: .leading, spacing: 0){
                    ImageBlurBgView(
                        imageUrl: event.image
                    )
                    
                    VStack(alignment: .leading){
                        Text(event.name)
                            .foregroundStyle(Color.primary)
                            .fontWeight(.bold)
                        
                        Text(dateFormatter(event.date))
                            .foregroundStyle(Color.secondary)
                            .font(.callout)
                    }
                    .padding(.vertical)
                    .padding(.horizontal, 16)
                }
            }
           
        } else {
            VStack(alignment: .leading, spacing: 0){
                LocalImageBlurBgView(resource: "event-placeholder")
                    .listRowInsets(EdgeInsets())
                
                VStack(alignment: .leading){
                    Text("Stillness")
                        .fontWeight(.bold)
                    
                    Text("There are no events scheduled")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                }
                .padding(.vertical)
                .padding(.horizontal, 16)
            }
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    let featuredEvent = FeaturedEvent(
        eventId: "CygSn1RT8DEhKAvm9txR",
        image: "https://www.chateau-saumur.fr/templates/yootheme/cache/facade-chateau-saumur-49400-e139cc29.jpeg",
        name: "Festa nel castello",
        date: "2020-12-7",
    )

    FeaturedEventView(
        path: $path,
        featuredEvent: featuredEvent,
    )
}
