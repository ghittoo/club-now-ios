//
//  AboutUsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct AboutUsView: View {
    var body: some View {
        List{
            NavigationLink(value: MoreNavigation.whoWeAre){
                Label("Who we are", systemImage: "person.3")
            }
            
            NavigationLink(value: MoreNavigation.specialDedication){
                Label("Special dedication", systemImage: "heart")
            }
        }
        .navigationTitle("About us")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    AboutUsView()
}
