//
//  TemporaryClosureView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 23/08/25.
//

import SwiftUI

struct TemporaryClosureView: View {
    @State private var showDescriptionSheet = false
    let temporaryClosure: TemporaryClosure
    let serverDate: String
    
    var start: Date { stringToDate(temporaryClosure.start) }
    var end: Date { stringToDate(temporaryClosure.end) }
    var server: Date { stringToDate(serverDate) }
    
    init(temporaryClosure: TemporaryClosure, serverDate: String) {
        self.temporaryClosure = temporaryClosure
        self.serverDate = serverDate
    }

    var body: some View {
        if(server < start) {
            if temporaryClosure.start == temporaryClosure.end {
                Text("Club ") +
                Text("closed").fontWeight(.bold) +
                Text(" on ") +
                Text(dateFormatter(temporaryClosure.start)).fontWeight(.bold) +
                Text(".")
                
            } else {
                Text("Club ") +
                Text("closed").fontWeight(.bold) +
                Text(" from ") +
                Text(dateFormatter(temporaryClosure.start)).fontWeight(.bold) +
                Text(" to ") +
                Text(dateFormatter(temporaryClosure.end)).fontWeight(.bold) +
                Text(".").foregroundStyle(.secondary)
            }
            
        } else if (start <= server && server <= end) {
            Text("Club ").foregroundStyle(.secondary) +
            Text("closed").fontWeight(.bold) +
            Text(" until ").foregroundStyle(.secondary) +
            Text(dateFormatter(temporaryClosure.end)).fontWeight(.bold) +
            Text(".").foregroundStyle(.secondary)
        }
        
        Button{
            showDescriptionSheet = true
            
        } label: {
            Label("Learn more", systemImage: "plus")
                .foregroundStyle(Color.primary)
        }
        .sheet(isPresented: $showDescriptionSheet){
            TemporaryClosureSheetView(
                title: "Temporary closure",
                start: temporaryClosure.start,
                end: temporaryClosure.end,
                text: temporaryClosure.message,
            )
        }
    }
    
}

#Preview {
    let temporaryClosure = TemporaryClosure(
        message: "Club chiuso causa pioggia",
        start: "2025-12-10",
        end: "2025-12-12",
    )
    let serverDate = "2025-12-11"
    
    TemporaryClosureView(
        temporaryClosure: temporaryClosure,
        serverDate: serverDate
    )
}
