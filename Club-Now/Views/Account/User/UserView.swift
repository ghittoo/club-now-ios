//
//  UserView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

import SwiftUI

struct UserView: View {
    @State var userViewModel = UserViewModel()
    
    var body: some View {
        Group{
            if let userRecap = userViewModel.userRecap{
                List{
                    Section{
                        UserRecapView(
                            userRecap: userRecap
                        )
                    }
                    
                    Section("Preferences"){
                        NavigationLink(value: UserNavigation.favorites){
                            Label("Favorite clubs", systemImage: "heart")
                        }
                        
                        NavigationLink(value: UserNavigation.reviews){
                            Label("Reviews", systemImage: "star")
                        }
                    }
                    
                    Section{
                        NavigationLink(value: UserNavigation.userSettings){
                            Label("Settings", systemImage: "gear")
                        }
                    }
                    
                    MoreView()
                    LogoutButtonView()
                }
                .listSectionSpacing(12)
                .listStyle(.insetGrouped)
                .contentMargins(.top, 12, for: .scrollContent)
                
            } else {
                ProgressView()
            }
        }
        .navigationTitle("Account")
        .navigationBarTitleDisplayMode(.inline)
        .task{ await userViewModel.loadUserData() }
        .alert("Error", isPresented: $userViewModel.showErrorBanner){
            Button("Ok") { userViewModel.hideError() }
            
        } message: {
            if let errorMessage = userViewModel.errorMessage{
                Text(errorMessage)
            }
        }
    }
}

#Preview {
    @Previewable @State var path = NavigationPath()
    AuthManager.setSessionId("f9d3a2d6-c745-4a17-b384-cab72228fafa")

    return UserView()
        .environment(AuthManager())
}
