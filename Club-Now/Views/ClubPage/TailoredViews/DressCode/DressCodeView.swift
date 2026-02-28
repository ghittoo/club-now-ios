//
//  DressCodeView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 24/08/25.
//

import SwiftUI

struct DressCodeView: View {
    let dressCode: String
    
    var body: some View {
        Text("The recommended dress code is: ").foregroundStyle(.secondary) +
        Text(dressCode).fontWeight(.semibold) +
        Text(".").foregroundStyle(.secondary)
    }
}

#Preview {
    let dressCode = "Elegant"
    
    DressCodeView(
        dressCode: dressCode
    )
}
