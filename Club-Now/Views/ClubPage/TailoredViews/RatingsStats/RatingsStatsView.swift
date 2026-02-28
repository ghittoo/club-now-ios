//
//  RatingsStatsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 26/08/25.
//

import SwiftUI

struct RatingsStatsView: View {
    let ratings: Ratings
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("★★★★★")
                ProgressView(
                    value: Double(ratings.totalRatings[4]),
                    total: Double(getTotalRatings(ratings.totalRatings))
                )
            }
            HStack {
                Text("★").foregroundStyle(Color.clear) + Text("★★★★")
                ProgressView(
                    value: Double(ratings.totalRatings[3]),
                    total: Double(getTotalRatings(ratings.totalRatings))
                )
            }
            HStack {
                Text("★★").foregroundStyle(Color.clear) + Text("★★★")
                ProgressView(
                    value: Double(ratings.totalRatings[2]),
                    total: Double(getTotalRatings(ratings.totalRatings))
                )
            }
            HStack {
                Text("★★★").foregroundStyle(Color.clear) + Text("★★")
                ProgressView(
                    value: Double(ratings.totalRatings[1]),
                    total: Double(getTotalRatings(ratings.totalRatings))
                )
            }
            HStack {
                Text("★★★★").foregroundStyle(Color.clear) + Text("★")
                ProgressView(
                    value: Double(ratings.totalRatings[0]),
                    total: Double(getTotalRatings(ratings.totalRatings))
                )
            }
        }
    }
    
    private func getTotalRatings(_ ratingsToCount: [Int]) -> Int{
        var acc = 0
        
        for tot in ratingsToCount {
            acc += tot
        }
        
        if acc > 0 {
            return acc
            
        } else {
            return 1 //fallback se non c'è nessuna recensione altrimenti appaiono le rotelle di caricamento infinito
        }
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
    
    RatingsStatsView(
        ratings: ratings
    )
}
