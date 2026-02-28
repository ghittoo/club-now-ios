//
//  SkeletonGroupClubCardView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

import SwiftUI

struct SkeletonGroupClubCardView: View {
    
    var body: some View {
        VStack(spacing: cardSpacing){
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
            SkeletonClubCardView()
        }
    }
}
