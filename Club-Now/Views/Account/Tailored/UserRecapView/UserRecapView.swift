//
//  UserRecap.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

import SwiftUI

struct UserRecapView: View {
    let userRecap: UserRecap
    
    var body: some View {
        HStack(spacing: 12){
            if let imageUrl = userRecap.image {
                AsyncImage(url: URL(string: imageUrl)) { image in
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
                
            } else {
                Image("default-user-picture-placeholder")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 25))
            }
            
            Text("\(userRecap.name) \(userRecap.surname)").fontWeight(.bold)
        }
    }
}

#Preview {
    let userRecap = UserRecap(
        name: "Michele",
        surname: "Ghittoni",
        image: nil
    )
    
    UserRecapView(
        userRecap: userRecap
    )
}
