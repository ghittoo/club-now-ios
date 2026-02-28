//
//  GuestPageView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct GuestView: View {
    var body: some View {
        List{
            Section{
                NavigationLink(value: AuthNavigation.login){
                    Label("Login / Register", systemImage: "person.crop.circle")
                }
                .foregroundStyle(.white)
            }
            .listRowBackground(Color.blue)
            
            Section{
                NavigationLink(value: AuthNavigation.login){
                    Label("Register your club", systemImage: "arrow.right.circle")
                }
            }
            
            MoreView()
        }
        .navigationTitle("Account")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    AuthManager.deleteSessionId()
    
    return GuestView()
        .environment(AuthManager())
}
