//
//  SkeletonImageCarousel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 21/08/25.
//

import SwiftUI

struct SkeletonImageCarousel: View {
    var body: some View {
        ZStack{
            VStack{
                SkeletonElement()
                    .scrollIndicators(.hidden)
                    .scrollTargetBehavior(.paging)
                    .frame(width: UIScreen.main.bounds.width, height: 350)
            }
            
            VStack{
                HStack {
                    SkeletonElement()
                        .font(.caption)
                        .foregroundColor(.white)
                        .frame(width: 40, height: 20)
                        .background(Color.black.opacity(0.2))
                        .cornerRadius(15)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .padding(10)
            }
            .frame(height: 350)
        }
    }
}


#Preview {
    SkeletonImageCarousel()
}
