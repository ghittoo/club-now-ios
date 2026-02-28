//
//  SkeletonGroupFavoriteCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import SwiftUI

struct SkeletonGroupFavoriteCardView: View {
    var body: some View {
        Section{
            SkeletonFavoriteCardView()
                .listRowInsets(EdgeInsets(.zero))
        }
        
        Section{
            SkeletonFavoriteCardView()
                .listRowInsets(EdgeInsets(.zero))
        }
        
        Section{
            SkeletonFavoriteCardView()
                .listRowInsets(EdgeInsets(.zero))
        }
        
        Section{
            SkeletonFavoriteCardView()
                .listRowInsets(EdgeInsets(.zero))
        }
    }
}

#Preview {
    SkeletonGroupFavoriteCardView()
}
