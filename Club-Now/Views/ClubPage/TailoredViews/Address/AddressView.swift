//
//  AddressView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 21/08/25.
//

import SwiftUI

struct AddressView: View {
    let country: String
    let city: String
    let street: String
    let streetNumber: String
    let area: String?
    
    var body: some View {
        VStack(alignment: .leading){
            Text("\(city), \(country)")
                .fontWeight(.bold)
            
            Text("\(street) \(streetNumber)\(area != nil ? ", \(area!)" : "")")
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    let country = "Italia"
    let city = "Roma"
    let street = "Via dell'archibugio"
    let streetNumber = "7"
    let area = "Navigli"
    
    AddressView(
        country: country,
        city: city,
        street: street,
        streetNumber: streetNumber,
        area: area
    )
}
