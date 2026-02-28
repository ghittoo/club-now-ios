//
//  UserSettingsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 17/09/25.
//

import SwiftUI

struct UserSettingsView: View {
    var body: some View {
        List{
            Section{
                NavigationLink(value: UserNavigation.editPersonalInformation){
                    Label("Edit personal information", systemImage: "person.crop.circle.badge.ellipsis")
                }
                NavigationLink(value: UserNavigation.editProfilePicture){
                    Label("Edit profile picture", systemImage: "person.fill.viewfinder")
                }
            }
            
            Section{
                NavigationLink(value: UserNavigation.editEmail){
                    Label("Edit email address", systemImage: "envelope.fill")
                }
                NavigationLink(value: UserNavigation.editPassword){
                    Label("Edit password", systemImage: "key.fill")
                }
            }
            
            Section{
                NavigationLink(value: UserNavigation.deleteAccount){
                    Label("Delete account", systemImage: "person.slash.fill")
                        .foregroundStyle(Color.red)
                }
            }
            
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    UserSettingsView()
}
