//
//  ContentView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/08/25.
//

import SwiftUI

struct ContentView: View {
    @State var authManager = AuthManager()
    
    var body: some View {
        TabView{
            Tab("Explore", systemImage: "magnifyingglass") {
                HomePage()
            }
            
            Tab("Favorite", systemImage: "heart") {
                HomePage()
            }
            
            Tab("Account", systemImage: "person") {
                AccountTabView()
            }
        }
        .environment(authManager)
        .task{ await authManager.check() }
    }
}

#Preview {
    ContentView()
}
