//
//  OwnerView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

import SwiftUI

struct OwnerView: View{
    @State var ownerViewModel = OwnerViewModel()
    
    var body: some View{
        Group{
            if let ownerRecap = ownerViewModel.ownerRecap{
                List{
                    Section{
                        OwnerRecapView(
                            ownerRecap: ownerRecap
                        )
                    }
                    
                    Section("Preferences"){
                        Label("Events", systemImage: "calendar")
                        Label("Club preferences", systemImage: "switch.2")
                    }
                    
                    Section{
                        Label("Temporary closure", systemImage: "nosign")
                        Label("Opening season", systemImage: "calendar")
                    }
                    
                    Section{
                        Label("Settings", systemImage: "gear")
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
        .task{ await ownerViewModel.loadOwnerData() }
        .alert("Error", isPresented: $ownerViewModel.showErrorBanner){
            Button("Ok") { ownerViewModel.hideError() }
            
        } message: {
            if let errorMessage = ownerViewModel.errorMessage{
                Text(errorMessage)
            }
        }
    }
}

#Preview{
    AuthManager.setSessionId("4cd85263-ef4b-420a-9ef6-87697f1a67d3")
    
    return OwnerView()
        .environment(AuthManager())
    
}
