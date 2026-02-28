//
//  EventPrices.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import SwiftUI

struct EventPricesView: View {
    @State var eventPricesViewModel: EventPricesViewModel
    
    init(eventId: String){
        self.eventPricesViewModel = EventPricesViewModel(eventId: eventId)
    }
    
    var body: some View {
        List{
            if eventPricesViewModel.isLoading {
                SkeletonEventPricesView()
                
            } else if let eventPrices = eventPricesViewModel.eventPrices{
                Section{
                    EventRecapView(
                        image: eventPrices.image,
                        name: eventPrices.name,
                        date: eventPrices.date,
                        clubName: eventPrices.clubName,
                        city: eventPrices.city,
                        rating: eventPrices.rating,
                        description: eventPrices.description
                    )
                }
                .listRowInsets(EdgeInsets(.zero))
                .navigationTitle(eventPrices.name)
                .navigationBarTitleDisplayMode(.inline)
                
                Section{
                    Label("Online booking is currently not available", systemImage: "info.circle").font(.callout)
                }
                .listRowBackground(Color.orange)

                ForEach(eventPrices.prices){ price in
                    Section{
                        PriceCardView(
                            data: price
                        )
                    }
                }
            }
        }
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
        .task{
            do{
                try await eventPricesViewModel.loadEventPrices()
                
            } catch {
                print("Error fetching or decoding club data: \(error)")
            }
        }
    }
}

#Preview {
    let eventId = "CygSn1RT8DEhKAvm9txR"
    
    EventPricesView(
        eventId: eventId
    )
}
