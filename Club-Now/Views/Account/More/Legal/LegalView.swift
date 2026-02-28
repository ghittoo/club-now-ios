//
//  LegalView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct LegalView: View {
    @State private var cookieToggle: Bool
    private var cookiePreference: Cookie?
    
    init(){
        cookiePreference = Cookie.loadCookiePreferences()
        
        if let preference = cookiePreference?.allow{
            cookieToggle = preference
            
        } else {
            cookieToggle = false
        }
    }
    
    var body: some View {
        List{
            Section{
                Toggle(isOn: $cookieToggle){
                    Text("Allow optional cookies")
                }
                .disabled(cookiePreference == nil)
                .onChange(of: cookieToggle) { _, newValue in
                    Cookie.saveCookiePreference(Cookie(allow: cookieToggle))
                }
            } header: {
                Text("Cookies")
                
            } footer: {
                Text("Optional third-party cookies which are used to display relevant advertisements and gather analytical insights.")
            }
            
            Section{
                NavigationLink(value: MoreNavigation.privacyPolicy){
                    Label("Privacy policy", systemImage: "lock.shield")
                }
            }
            
            Section{
                NavigationLink(value: MoreNavigation.termsAndConditions){
                    Label("Terms of service", systemImage: "text.document")
                }
            }
        }
        .navigationTitle("Legal")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
    }
}

#Preview {
    LegalView()
}
