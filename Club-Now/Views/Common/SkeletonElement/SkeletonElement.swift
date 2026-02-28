//
//  SkeletonElement.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 10/08/25.
//

import SwiftUI

struct SkeletonElement: View {
    @State private var isPulsing = false

    var body: some View {
        Rectangle()
            .fill(Color.gray.opacity(0.3))
            .opacity(isPulsing ? 0.5 : 1.0)
            .animation(
                Animation.easeInOut(duration: 0.7)
                    .repeatForever(autoreverses: true),
                value: isPulsing
            )
            .onAppear{ isPulsing = true }
    }
}
