//
//  RatingsInfoView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 26/08/25.
//

import SwiftUI

struct RatingsInfoView: View {
    let ratings: Ratings
    
    var body: some View {
        Text("The club has ").foregroundStyle(.secondary) +
        Text("\(getTotalRatings(ratings.totalRatings)) ratings").fontWeight(.semibold) +
        Text(" with an average rating of ").foregroundStyle(.secondary) +
        Text(ratingFormatter(ratings.averageRating)).fontWeight(.semibold) +
        Text(".").foregroundStyle(.secondary)
    }
    
    private func getTotalRatings(_ ratingsToCount: [Int]) -> Int{
        var acc = 0
        
        for tot in ratingsToCount {
            acc += tot
        }
        
        return acc
    }
}

#Preview {
    let ratings = Ratings(
        averageRating: 4.75,
        totalRatings: [
            0,
            3,
            5,
            3,
            7,
        ]
    );
    
    RatingsInfoView(
        ratings: ratings
    )
}
