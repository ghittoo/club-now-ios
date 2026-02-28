//
//  UserRecap.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

import SwiftUI

struct OwnerRecapView: View {
    let ownerRecap: OwnerRecap
    
    var body: some View {
        HStack(spacing: 12){
            AsyncImage(url: URL(string: ownerRecap.image)) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipped()
                    .clipShape(Circle())
                
            } placeholder: {
                SkeletonElement()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipped()
                    .clipShape(Circle())
            }
            
            Text("\(ownerRecap.clubName)").fontWeight(.semibold)
        }
    }
}

#Preview {
    let ownerRecap = OwnerRecap(
        clubName: "Blue riviera",
        image: "https://kitchen.club-now.com/Clubs/4bf2BgdZmZ3GoOHgFWiy/4kVvDGXnRyiJ0ZeS5vAH.webp",
        isVerified: false
    )
    
    OwnerRecapView(
        ownerRecap: ownerRecap
    )
}
