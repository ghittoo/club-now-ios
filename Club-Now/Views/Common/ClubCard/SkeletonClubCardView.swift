//
//  SkeletonClubCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/08/25.
//

import SwiftUI

struct SkeletonClubCardView: View {
    
    var body: some View {
        VStack{
            SkeletonElement()
                .aspectRatio(1, contentMode: .fit)
                .cornerRadius(15)

            VStack(spacing: 5){
                HStack{
                    SkeletonElement()
                        .frame(width: 180, height: 17)
                        .cornerRadius(7)
                    
                    Spacer()
                    
                    SkeletonElement()
                        .frame(width: 40, height: 17)
                        .cornerRadius(7)
                }
                
                HStack{
                    SkeletonElement()
                        .frame(width: 100, height: 17)
                        .cornerRadius(7)
                    
                    Spacer()
                }
                .padding(.top, 4)
                
                HStack{
                    SkeletonElement()
                        .frame(width: 90, height: 17)
                        .cornerRadius(7)
                    
                    Spacer()
                }
                .padding(.top, 4)
                
            }
            .padding(.top, 6)
            
        }
        .foregroundStyle(.blue)
        
    }
}

#Preview {
    SkeletonClubCardView()
}
