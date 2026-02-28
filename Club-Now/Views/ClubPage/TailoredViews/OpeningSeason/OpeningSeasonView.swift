//
//  OpeningSeasonView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 23/08/25.
//

import SwiftUI

struct OpeningSeasonView: View {
    let season: Season
    
    var body: some View {
        VStack(alignment: .leading){
            if season.seasonId == 0 {
                Text("Season:").foregroundStyle(.secondary) +
                Text(" Summer").fontWeight(.semibold) +
                Text(".").foregroundStyle(.secondary) +
                
                Text("\nFrom ").foregroundStyle(.secondary) +
                Text("\(dateFormatter(season.opening!))").fontWeight(.semibold) +
                Text(" to ").foregroundStyle(.secondary) +
                Text("\(dateFormatter(season.closure!))").fontWeight(.semibold) +
                Text(".").foregroundStyle(.secondary)
                
            } else if season.seasonId == 1{
                Text("Season: ").foregroundStyle(.secondary) +
                Text(" Winter").fontWeight(.semibold) +
                Text(".").foregroundStyle(.secondary) +
                
                Text("\nFrom ").foregroundStyle(.secondary) +
                Text("\(dateFormatter(season.opening!))").fontWeight(.semibold) +
                Text(" to ").foregroundStyle(.secondary) +
                Text("\(dateFormatter(season.closure!))").fontWeight(.semibold) +
                Text(".").foregroundStyle(.secondary)
                
            } else if (season.seasonId == 2){
                Text("Season: ").foregroundStyle(.secondary) +
                Text(" Year-round").fontWeight(.semibold) +
                Text(".").foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    let season = Season(
        seasonId: 1,
        opening: "2020-10-09",
        closure: "2021-03-13"
    )
    
    OpeningSeasonView(
        season: season
    )
}
