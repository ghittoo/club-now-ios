//
//  ServicesView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 24/08/25.
//

import SwiftUI

struct ServicesView: View {
    @State private var showServicesSheet = false
    let services: [Service]
    
    var body: some View {
        ForEach(services.prefix(3)) { service in
            Label{
                Text(service.name).fontWeight(.semibold)
            } icon: {
                Image(service.id).renderingMode(.template)
            }
            .foregroundStyle(.primary)
        }
        
        Button{
            showServicesSheet = true
            
        } label: {
            Label("Show more", systemImage: "plus")
        }
        .sheet(isPresented: $showServicesSheet){
            ServicesSheetView(
                services: services
            )
        }
    }
    
    private struct ServicesSheetView: View {
        @Environment(\.dismiss) private var dismiss
        let services: [Service]
        
        var body: some View {
            NavigationStack {
                List {
                    ForEach(services) { service in
                        Label {
                            Text(service.name).fontWeight(.semibold)
                        } icon: {
                            Image(service.id).renderingMode(.template)
                        }
                        .foregroundStyle(.primary)
                    }
                }
                .listSectionSpacing(12)
                .listStyle(.insetGrouped)
                .contentMargins(.top, 12, for: .scrollContent)
                .navigationTitle("Services")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("Close") { dismiss() }
                    }
                }
            }
        }
    }
}

#Preview {
    let services = [
        Service(
            id: "WL83dSZM994PUwHBggbd",
            name: "Cocktail Bar",
            icon: "https://kitchen.club-now.com/Services/WL83dSZM994PUwHBggbd.svg"
        ),
        Service(
            id: "n56F6ayoHc8YcYiXjaHq",
            name: "Parcheggio",
            icon: "https://kitchen.club-now.com/Services/n56F6ayoHc8YcYiXjaHq.svg"
        ),
        Service(
            id: "Fw1emn3WsGss3KvmRtEO",
            name: "Narghilè",
            icon: "https://kitchen.club-now.com/Services/Fw1emn3WsGss3KvmRtEO.svg"
        ),
        Service(
            id: "WJVynf1Kf7A3h4Ccw83v",
            name: "Guardaroba",
            icon: "https://kitchen.club-now.com/Services/WJVynf1Kf7A3h4Ccw83v.svg"
        ),
    ]
    
    ServicesView(services: services)
}
