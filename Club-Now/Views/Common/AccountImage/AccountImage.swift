//
//  AccountImage.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 17/09/25.
//

import SwiftUI

struct AccountImage<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        Circle()
            .foregroundStyle(Color.clear)
            .aspectRatio(1, contentMode: .fit)
            .overlay(
                Group{
                    content
                        .clipShape(Circle())
                }
            )
            .padding(20)

    }
}

#Preview {
    
    AccountImage{
        Image("default-user-picture-placeholder")
    }
}
