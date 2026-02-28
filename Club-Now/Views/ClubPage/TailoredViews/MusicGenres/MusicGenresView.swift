//
//  MusicGenresView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 24/08/25.
//

import SwiftUI

struct MusicGenresView: View {
    let musicGenres: [String]
    
    var body: some View {
        Text(musicGenres.count == 1
             ? "The club’s featured music genre is: "
             : "The club’s featured music genres are: "
        ).foregroundStyle(.secondary) +
        genresToString(musicGenres) +
        Text(".").foregroundStyle(.secondary)
    }
    
    private func genresToString(_ musicGenres: [String]) -> Text {
        var element = Text("")
        
        for (idx, genre) in musicGenres.enumerated() {
            if idx != 0 && idx != musicGenres.count - 1 {
                element = element + Text(", ").foregroundStyle(.secondary)
                
            } else if idx != 0 && idx == musicGenres.count - 1 {
                element = element + Text(" and ").foregroundStyle(.secondary)
            }
            
            element = element + Text(genre).fontWeight(.semibold)
        }
        
        return element
    }
}

#Preview {
    let musicGenres: [String] = [
        "Pop",
        "Reggaeton",
        "Latin american",
    ]
    
    MusicGenresView(musicGenres: musicGenres)
}
