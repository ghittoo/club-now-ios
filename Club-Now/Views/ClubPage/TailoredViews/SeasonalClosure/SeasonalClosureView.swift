//
//  SeasonalClosureView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 23/08/25.
//

import SwiftUI

struct SeasonalClosureView: View {
    let season: Season
    let serverDate: String
    
    var server: Date { stringToDate(serverDate) }
    var opening: Date { stringToDate(season.opening!) }
    var closure: Date { stringToDate(season.closure!) }
    
    init(season: Season, serverDate: String) {
        self.season = season
        self.serverDate = serverDate
    }
    
    var body: some View {
        if (server < opening || closure < server) {
            VStack(alignment: .leading){
                Text("The club is ") +
                Text("closed").fontWeight(.bold) +
                Text(" for the season.")
            }
        }
    }
}

#Preview {
    let season = Season(
        seasonId: 1,
        opening: "2020-10-11",
        closure: "2021-03-13"
    )
    let serverDate = "2020-10-01"
    
    SeasonalClosureView(
        season: season,
        serverDate: serverDate
    )
}
