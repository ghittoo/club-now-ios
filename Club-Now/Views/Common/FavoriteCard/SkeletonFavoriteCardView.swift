//
//  SkeletonFavoriteCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import SwiftUI

struct SkeletonFavoriteCardView: View{
    
    var body: some View {
        VStack(spacing: 0){
            SkeletonElement()
                .frame(height: 300)
            
            VStack(alignment: .leading){
                HStack{
                    SkeletonElement()
                        .frame(width: 190, height: 22, alignment: .leading)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    Spacer()

                    SkeletonElement()
                        .frame(width: 50, height: 22, alignment: .leading)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }

                SkeletonElement()
                    .frame(width: 160, height: 22, alignment: .leading)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .padding(.vertical)
            .padding(.horizontal, 16)
        }

        SkeletonElement()
            .frame(width: 200, height: 22, alignment: .leading)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .frame(maxWidth: .infinity)
    }
}

#Preview {
    SkeletonFavoriteCardView()
}
