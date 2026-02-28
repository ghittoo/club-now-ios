//
//  SkeletonEventPricesView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/09/25.
//

import SwiftUI

struct SkeletonEventPricesView: View {
    var body: some View {
        Section{
            SkeletonElement()
                .frame(height: 350)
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
    SkeletonEventPricesView()
}
