//
//  FeaturedEvent.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 23/08/25.
//

import SwiftUI

struct ImageBlurBgView: View {
    let imageUrl: String
    
    var body: some View {
        ZStack {
            AsyncImage(url: URL(string: imageUrl)) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .blur(radius: 10)
                
            } placeholder: {
                SkeletonElement()
                    .frame(height: 300)
                    .frame(maxHeight: 300)
            }
            
            AsyncImage(url: URL(string: imageUrl)) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .frame(maxHeight: 300)

            } placeholder: {
                SkeletonElement()
                    .frame(height: 300)
                    .frame(maxHeight: 300)
            }
        }
        .frame(maxHeight: 300)
        .clipped()
    }
}

#Preview {
    let imageUrl = "https://www.chateau-saumur.fr/templates/yootheme/cache/facade-chateau-saumur-49400-e139cc29.jpeg"
    
    ImageBlurBgView(
        imageUrl: imageUrl
    )
}
