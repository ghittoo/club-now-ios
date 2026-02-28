//
//  SkeletonEventCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 05/09/25.
//

import SwiftUI

struct SkeletonEventCardView: View {
    var body: some View {
        Section{
            VStack(spacing: 0){
                SkeletonElement()
                    .frame(height: 300)
                
                SkeletonElement()
                    .frame(height: 70)
            }
            SkeletonElement()
                .frame(height: 50)
        }
        .listRowInsets(EdgeInsets())
        
    }
}

#Preview {
    SkeletonEventCardView()
}
