//
//  DescriptionView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 24/08/25.
//

import SwiftUI

struct DescriptionView: View {
    @State private var showDescriptionSheet = false
    let description: String
    
    var body: some View {
        Text(description)
            .foregroundStyle(.secondary)
            .lineLimit(4)              
            .truncationMode(.tail)
        
        Button{
            showDescriptionSheet = true
            
        } label: {
            Label("Read more", systemImage: "plus")
            
        }
        .sheet(isPresented: $showDescriptionSheet){
            TextSheetView(
                title: "Desctiption",
                text: description,
            )
        }
    }
}

#Preview {
    let description = "Benvenuti al Blue Riviera, il nuovo volto della nightlife bresciana. Un club che non è solo un luogo, ma uno stile. Un universo raffinato dove il bianco non è solo un colore, ma un simbolo di purezza estetica, lusso riservato e scelte audaci. Ispirato alle residenze nobiliari francesi e ai private club internazionali, Blue Riviera è un’esperienza immersiva pensata per chi vive la notte con classe. Ambienti luminosi, linee pulite, arredi su misura e una cura maniacale dei dettagli danno vita a un’atmosfera sospesa tra il minimalismo contemporaneo e l’eleganza senza tempo. Ogni weekend, la musica diventa la colonna sonora di una società selezionata: DJ set raffinati, ritmi sensuali e vibrazioni rarefatte accompagnano drink d’autore in uno scenario dove nulla è lasciato al caso. La selezione all’ingresso è discreta ma decisa: qui non si entra, si appartiene. Blue Riviera è il salotto segreto della città, riservato a chi ha gusto, visione, e quel tocco inafferrabile che chiamiamo carisma."
    
    DescriptionView(
        description: description
    )
}
