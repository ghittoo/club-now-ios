//
//  SkeletonClubPricesView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/09/25.
//

import SwiftUI

struct SkeletonClubPricesView: View {
    var body: some View {
        Section{
            SkeletonElement()
                .frame(height: 320)
                .listRowInsets(EdgeInsets(.zero))
        }
        Section{
            SkeletonElement()
                .frame(height: 160)
                .listRowInsets(EdgeInsets(.zero))
        }
        Section{
            SkeletonElement()
                .frame(height: 180)
                .listRowInsets(EdgeInsets(.zero))

        }
        Section{
            SkeletonElement()
                .frame(height: 180)
                .listRowInsets(EdgeInsets(.zero))
        }
    }
}

#Preview {
    SkeletonClubPricesView()
}
