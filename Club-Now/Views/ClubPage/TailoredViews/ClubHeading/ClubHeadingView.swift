//
//  ClubHeadingView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 21/08/25.
//

import SwiftUI

struct ClubHeadingView: View {
    let name: String
    let averageRating: Double
    
    var body: some View {
        HStack{
            Text(name)
                .font(.title)
                .fontWeight(.bold)
            
            Spacer()
            
            Text(ratingFormatter(averageRating))
                .font(.headline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    let name = "Blue riviera"
    let averageRating = 3.8
    ClubHeadingView(name: name, averageRating: averageRating)
}
