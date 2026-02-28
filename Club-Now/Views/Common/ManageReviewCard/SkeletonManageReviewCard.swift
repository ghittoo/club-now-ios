//
//  SkeletonManageReviewCard.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import SwiftUI

struct SkeletonManageReviewCard: View {
    var body: some View {
        VStack(alignment: .leading){
            HStack{
                SkeletonElement()
                    .scaledToFill()
                    .frame(width: 48, height: 48)
                    .clipShape(Circle())
                    .clipped()
                
                VStack(alignment: .leading, spacing: 4){
                    SkeletonElement()
                        .frame(width: 120, height: 22)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    
                    HStack{
                        SkeletonElement()
                            .frame(width: 130, height: 12)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .font(.caption2)
                }
            }
        }
        
        HStack{
            Spacer()
            
            SkeletonElement()
                .frame(width: 100, height: 22)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Spacer()
            Spacer()
            
            SkeletonElement()
                .frame(width: 100, height: 22)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Spacer()
        }
    }
}

#Preview {
    SkeletonManageReviewCard()
}
