//
//  ImageCarousel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 20/08/25.
//

import SwiftUI

struct ImageCarouselView: View {
    let images: [String]
    @State private var currentIndex = 0

    init(_ images: [String]){
        self.images = images
    }
    
    var body: some View {
        ZStack{
            VStack {
                ScrollView(.horizontal) {
                    HStack(spacing: 0) {
                        ForEach(images, id: \.self) { imageUrl in
                            AsyncImage(url: URL(string: imageUrl)) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: UIScreen.main.bounds.width, height: 350)
                                    .clipped()
                                
                            } placeholder: {
                                SkeletonElement()
                                    .scaledToFill()
                                    .frame(width: UIScreen.main.bounds.width, height: 350)
                                    .clipped()
                                
                            }
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollIndicators(.hidden)
                .scrollTargetBehavior(.paging)
                .frame(height: 350)
                .onScrollGeometryChange(for: CGFloat.self) { geometry in
                    geometry.contentOffset.x
                    
                } action: { _, newOffset in
                    let screenWidth = UIScreen.main.bounds.width
                    let newIndex = Int(round(newOffset / screenWidth))
                    let clampedIndex = max(0, min(newIndex, images.count - 1))
                    
                    if clampedIndex != currentIndex {
                        currentIndex = clampedIndex
                    }
                }
            }
            
            VStack{
                HStack {
                    Text("\(currentIndex + 1) / \(images.count)")
                        .font(.caption)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 5)
                        .background(Color.black.opacity(0.6))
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
    let images = [
        "https://picsum.photos/280/180?random=\(1)",
        "https://picsum.photos/280/180?random=\(2)",
        "https://picsum.photos/280/180?random=\(3)",
        "https://picsum.photos/280/180?random=\(4)",
        "https://picsum.photos/280/180?random=\(5)",
        "https://picsum.photos/280/180?random=\(6)",
        "https://picsum.photos/280/180?random=\(7)",
        "https://picsum.photos/280/180?random=\(8)",
        "https://picsum.photos/280/180?random=\(9)",
        "https://picsum.photos/280/180?random=\(10)",
    ]
    ImageCarouselView(images)
}
