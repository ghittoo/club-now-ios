//
//  PriceCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import SwiftUI

struct PriceCardView: View {
    let data: PriceCard
    
    var body: some View {
        VStack{
            HStack{
                Text(data.accessType).fontWeight(.semibold)
                Spacer()
                Text("From ")
                    .foregroundStyle(.secondary)
                    .font(.callout) +
                Text("\(priceFormatter(data.pricePerPerson))\(data.currencySymbol)")
                    .fontWeight(.semibold)
                    .font(.callout)
            }
            if let womenDiscountPrice = data.womenDiscountPrice{
                HStack {
                    Spacer()
                    Text("Women's discount ")
                        .foregroundStyle(.secondary)
                        .font(.callout) +
                    Text("\(priceFormatter(womenDiscountPrice))\(data.currencySymbol)")
                        .fontWeight(.semibold)
                        .font(.callout)
                }
            }
        }
        
        VStack(alignment: .leading){
            if data.minParticipants == 1 && data.maxParticipants == 1{
                Text("Valid for one person only")
                    .foregroundStyle(.secondary)
                    .font(.callout)
                
            } else {
                (data.minParticipants == 1)
                    ? Text("Minimum \(data.minParticipants) person")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                    : Text("Minimum \(data.minParticipants) people")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                Text("Maximum \(data.maxParticipants) people")
                    .foregroundStyle(.secondary)
                    .font(.callout)
            }
        }
        
        VStack(alignment: .leading){
            Text(data.additionalInfo)
                .foregroundStyle(.secondary)
                .font(.callout)
        }
    }
}

#Preview {
    let data = PriceCard(
        accessType: "Ingresso base",
        currencySymbol: "€",
        pricePerPerson: 15.0000,
        womenDiscountPrice: 10.12000,
        minParticipants: 1,
        maxParticipants: 1,
        additionalInfo: "Ingresso base nel club con drink omaggio incluso."
    )
    
    PriceCardView(data: data)
}
