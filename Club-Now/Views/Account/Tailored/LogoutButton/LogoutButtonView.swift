//
//  LogoutButtonView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 11/09/25.
//

import SwiftUI

struct LogoutButtonView: View {
    @Environment(AuthManager.self) private var authManager

    var body: some View {
        Section{
            Button{
                Task{ await authManager.logout() }
                
            } label: {
                Label("Logout", systemImage: "rectangle.portrait.and.arrow.right")
                    .foregroundStyle(Color.red)
            }
        }
    }
}

#Preview {
    AuthManager.setSessionId("f")
    
    return LogoutButtonView()
        .environment(AuthManager())
}
