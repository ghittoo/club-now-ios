//
//  MoreView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 10/09/25.
//

import SwiftUI

struct MoreView: View {
    var body: some View {
        Section("More"){
            NavigationLink(value: MoreNavigation.aboutUs){
                Label("About us", systemImage: "building.2")
            }
            
            NavigationLink(value: MoreNavigation.support){
                Label("Support", systemImage: "questionmark.circle")
            }
            
            NavigationLink(value: MoreNavigation.legal){
                Label("Legal", systemImage: "document.on.document")
            }
            
            Label("Language", systemImage: "globe")
        }
    }
}

#Preview {
    MoreView()
}
