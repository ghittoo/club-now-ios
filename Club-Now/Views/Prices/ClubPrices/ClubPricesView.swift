//
//  EventPrices.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import SwiftUI

struct ClubPricesView: View {
    @State var clubPricesViewModel: ClubPricesViewModel
    
    init(clubId: String){
        self.clubPricesViewModel = ClubPricesViewModel(clubId: clubId)
    }
    
    var body: some View {
        List{
            if clubPricesViewModel.isLoading {
                SkeletonClubPricesView()
                
            } else if let clubPrices = clubPricesViewModel.clubPrices{
                Section{
                    ClubRecapView(
                        image: clubPrices.image,
                        clubName: clubPrices.clubName,
                        city: clubPrices.city,
                        country: clubPrices.country,
                        rating: clubPrices.rating,
                    )
                }
                .listRowInsets(EdgeInsets(.zero))
                .navigationTitle(clubPrices.clubName)
                .navigationBarTitleDisplayMode(.inline)
                
                Section{
                    Label("Online booking is currently not available", systemImage: "info.circle")
                        .font(.callout)
                }
                .listRowBackground(Color.orange)
                
                ForEach(clubPrices.prices){ price in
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
                try await clubPricesViewModel.loadEventPrices()
                
            } catch {
                print("Error fetching or decoding club data: \(error)")
            }
        }
    }
}

#Preview {
    let clubId = "4bf2BgdZmZ3GoOHgFWiy"
    
    ClubPricesView(
        clubId: clubId
    )
}
