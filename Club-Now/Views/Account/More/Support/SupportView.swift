//
//  SupportView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct SupportView: View {
    var body: some View {
        List{
            NavigationLink(value: MoreNavigation.contactUs){
                Label("Contact us", systemImage: "bubble.left.and.text.bubble.right")
            }
            
            NavigationLink(value: MoreNavigation.faqs){
                Label("FAQs", systemImage: "questionmark.circle")
            }
        }
        .navigationTitle("Support")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    SupportView()
}
