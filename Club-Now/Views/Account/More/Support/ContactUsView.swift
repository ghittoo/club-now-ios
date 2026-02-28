//
//  ContactUsView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import SwiftUI

struct ContactUsView: View {
    var body: some View {
        List{
            Section{
                VStack(alignment: .leading){
                    Text("Email us").fontWeight(.semibold)
                    
                    Text("support@club-now.com")
                        .foregroundStyle(.secondary)
                        .font(.callout)
                        .padding(.top, 1)
                }
            }
            
            Section{
                VStack(alignment: .leading){
                    Text("When to reach out").fontWeight(.semibold)
                    
                    Text("""
                You can contact us for any issue you encounter with the site and its operation, especially if you encounter bugs during use; this type of feedback is very valuable to us. In case you encounter such a problem, when contacting us, remember to provide as much information as possible (screenshots are really helpful ad well) so that we can immediately identify the source of the issue.
                
                We also urge users to contact us if they find that the information about the clubs provided on the site is incorrect, has changed, or is not accurate (e.g., wrong hours, wrong address, fictitious photos or information, prices different from those actually charged, etc).
                
                You can also contact us for any other problem not specified above; we will answer as soon as possible.
                """)
                    .foregroundStyle(.secondary)
                    .font(.callout)
                    .padding(.top, 1)
                }
            }
        }
        .navigationTitle("Contact us")
        .navigationBarTitleDisplayMode(.inline)
        .foregroundStyle(.primary)
        .listSectionSpacing(12)
        .listStyle(.insetGrouped)
        .contentMargins(.top, 12, for: .scrollContent)
    }
}

#Preview {
    ContactUsView()
}
