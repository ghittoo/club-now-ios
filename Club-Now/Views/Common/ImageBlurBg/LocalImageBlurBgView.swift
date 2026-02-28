//
//  LocalImageBlurBgView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 29/08/25.
//

import SwiftUI

struct LocalImageBlurBgView: View {
    let resource: String
    
    var body: some View {
        ZStack {
            Image(resource)
                .resizable()
                .scaledToFill()
                .blur(radius: 10)
            
            Image(resource)
                .resizable()
                .scaledToFit()
                .frame(height: 300)
                .frame(maxHeight: 300)
        }
        .frame(maxHeight: 300)
        .clipped()
    }
}

#Preview {
    let resource = "event-placeholder"
    
    LocalImageBlurBgView(
        resource: resource
    )
}
