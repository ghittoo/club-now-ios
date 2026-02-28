//
//  WhoWeAreView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct WhoWeAreView: View {
    var body: some View {
        List{
            Section{
                VStack(alignment: .leading){
                    Text("Who is behind Club-now?")
                        .fontWeight(.semibold)
                    
                    Text("The team behind club now is made up of young people with a strong passion for technology and its application to real-world use cases. The team aims to bring to life the reference point for nightlife, trying to eliminate all possible frictions that can ruin this experience.")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                        .padding(.top, 1)
                }
            }
        
            Section{
                VStack(alignment: .leading){
                    Text("Michele Ghittoni")
                        .fontWeight(.semibold)
                    
                    Text("Co-founder\nFront-end engineer")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                        .padding(.top, 1)
                }
            }
            
            Section{
                VStack(alignment: .leading){
                    Text("Luca Ponzini")
                        .fontWeight(.semibold)
                    
                    Text("Co-founder\nBack-end engineer")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                        .padding(.top, 1)
                }
            }
        }
        .navigationTitle("Who we are")
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(.primary)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    WhoWeAreView()
}
