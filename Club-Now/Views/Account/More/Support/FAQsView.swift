//
//  FAQsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct FAQsView: View {
    var body: some View {
        List{
            Section{
                VStack(alignment: .leading){
                    Text("What is Club-now?").fontWeight(.semibold)
                    
                    Text("Club-now is an innovative club aggregator which allows you to find the best clubs near you. Club-now also gives you all the informations needed such ad the price, the exact location, the hours, the events, etc.")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                        .padding(.top, 1)
                }
            }
            
            Section{
                VStack(alignment: .leading){
                    Text("Is the information about the clubs up to date?").fontWeight(.semibold)
                    
                    Text("It is the responsibility of the club owner or manager to keep the information up to date. If you notice that any details on a club's page are no longer accurate, please reach out to us.")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                        .padding(.top, 1)
                }
            }
            
            Section{
                VStack(alignment: .leading){
                    Text("Why do i need a Club-now account?").fontWeight(.semibold)
                    
                    Text("With a Club Now account, you can unlock the full Club Now experience, including features like adding clubs to your favorites, leaving reviews to share your experiences with others, and much more.")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                        .padding(.top, 1)
                }
            }
        }
        .navigationTitle("FAQs")
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(.primary)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    FAQsView()
}
