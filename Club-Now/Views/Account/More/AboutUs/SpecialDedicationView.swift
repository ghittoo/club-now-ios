//
//  SpecialDedicationView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct SpecialDedicationView: View {
    var body: some View {
        List{
            VStack(alignment: .leading){
                Text("To my parents")
                    .fontWeight(.semibold)
                
                Text("""
                I dedicate this project to my parents, Albina and Andrea, who from high above in the heavens are surely watching over me. Life is full of coincidences that often lead to opportunities that, if seized, can completely change a person's destiny.

                The intuition to create club-now came to me by pure coincidence while I was in another city for a matter related to my mother. When I tried to search for something to do in the evening on Google without getting any results, I thought "why don't I do it myself?"

                I seized the opportunity without hesitation.

                Thank you Mom, thank you Dad.

                Michele.
                """)
                    .foregroundStyle(.secondary)
                    .font(.callout)
                    .padding(.top, 1)
            }
        }
        .navigationTitle("Special dedication")
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(.primary)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    SpecialDedicationView()
}
