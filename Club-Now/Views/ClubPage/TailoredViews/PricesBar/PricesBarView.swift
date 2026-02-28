//
//  PricesBarView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/09/25.
//

import SwiftUI

struct PricesBarView: View {
    @Binding var path: NavigationPath
    
    let clubId: String
    let prices: [Price]
    
    var body: some View {
        VStack{
            Spacer()
            
            HStack(spacing: 20){
                Text("Prices from: ").foregroundStyle(.secondary) +
                Text(lowestPrice(prices)).fontWeight(.semibold)
                                    
                Button{
                    path.append(NavDestinations.ClubPrices(clubId: clubId))
                    
                } label: {
                    Text("See more")
                        .frame(height: 44)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                        .font(.callout)
                }
                .background(Color.blue)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 25))
                
            }
            .padding()
            .background(.regularMaterial)
        }
        .padding(.bottom, 25)
        .ignoresSafeArea(.all, edges: .bottom)
    }
    
    private func lowestPrice(_ prices: [Price]) -> String {
        var lowestPrice = prices[0].pricePerPerson
        var currencySymbol = prices[0].currencySymbol
        
        prices.forEach{ price in
            if price.pricePerPerson < lowestPrice {
                lowestPrice = price.pricePerPerson
                currencySymbol = price.currencySymbol
            }
        }
        
        return "\(priceFormatter(lowestPrice))\(currencySymbol)"
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    let clubId = "4bf2BgdZmZ3GoOHgFWiy"
    let prices = [
        Price(
            accessType: "Ingresso base",
            currencySymbol: "€",
            pricePerPerson: 10.99,
            minParticipants: 1,
            maxParticipants: 1,
            additionalInfo: "festa"
        ),
        Price(
            accessType: "Privè",
            currencySymbol: "€",
            pricePerPerson: 15.80,
            minParticipants: 1,
            maxParticipants: 1,
            additionalInfo: "festa"
        ),
    ]
    
    PricesBarView(
        path: $path,
        clubId: clubId,
        prices: prices,
    )
}
