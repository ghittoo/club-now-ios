//
//  QuickActions.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 21/08/25.
//

import SwiftUI

struct QuickActionsView: View {
    @State var quickActionsViewModel: QuickActionsViewModel
    
    init(clubId: String, maps: Map, isFavorite: Bool?){
        self.quickActionsViewModel = QuickActionsViewModel(
            clubId: clubId,
            maps: maps,
            isFavorite: isFavorite,
        )
    }
    
    var body: some View {
        HStack{
            Button{
                if quickActionsViewModel.maps.appleMapsUrl != nil, let url = URL(string: quickActionsViewModel.maps.appleMapsUrl!){
                    UIApplication.shared.open(url)
                    
                } else if let url = URL(string: quickActionsViewModel.maps.googleMapsUrl) {
                    UIApplication.shared.open(url)
                }
                
            } label: {
                Label("Open in maps", systemImage: "mappin.circle.fill")
            }
            
            Spacer()
            
            HStack(spacing: 20){
                Button{
                    Task{
                        try await quickActionsViewModel.toggleFavorites()
                    }
                } label: {
                    quickActionsViewModel.isFavorite == true
                        ? Image(systemName: "heart.fill")
                        : Image(systemName: "heart")
                }
                .sensoryFeedback(
                    .impact(flexibility:
                        .rigid,
                        intensity: 1
                    ),
                    trigger: quickActionsViewModel.isLoading,
                    condition: { newValue, arg in
                        newValue == true
                    }
                )
                
                ShareLink(
                    item: URL(string: "https://club-now.com/club/\(quickActionsViewModel.clubId)")!,
                    label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                )
            }
        }
        .foregroundStyle(.primary)

    }}

#Preview {
    let map = Map(
        appleMapsUrl: "https://maps.apple.com/place?address=Via%20Valtellina%2018,%2020159%20Milano%20MI,%20Italia&coordinate=45.491178,9.181836&name=Bottega%20Valtellina%2018&place-id=I4A0103A81AF3233C&map=explore",
        googleMapsUrl: "https://maps.app.goo.gl/PWvVEW5o9f4JC9qM6",
    )
    let isFavorite = false
    let clubId = "4bf2BgdZmZ3GoOHgFWiy"
    
    QuickActionsView(
        clubId: clubId,
        maps: map,
        isFavorite: isFavorite,
    )
}
