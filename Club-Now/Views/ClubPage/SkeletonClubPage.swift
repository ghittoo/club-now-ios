//
//  SkeletonClubPage.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 21/08/25.
//

import SwiftUI

struct SkeletonClubPage: View {
    @State private var listHeight: CGFloat = 5000 //usato insieme all'onScrollGeometryChange perchè altrimenti List dentro all'elemento Scroll view collassa e ha altezza 0
    
    var body: some View {
        ScrollView{
            VStack(spacing: 0){
                SkeletonImageCarousel()
                
                List {
                    Section{
                        HStack{
                            SkeletonElement()
                                .frame(width: 150, height: 30)
                                .cornerRadius(7)
                            
                            Spacer()
                            
                            SkeletonElement()
                                .frame(width: 45, height: 20)
                                .cornerRadius(7)
                        }
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(top: 0, leading: 12, bottom: 0, trailing: 12))
                    }
                    
                    Section{
                        SkeletonElement()
                            .frame(height: 60)
                            .listRowInsets(EdgeInsets())

                        SkeletonElement()
                            .frame(height: 44)
                            .listRowInsets(EdgeInsets())
                    }
                    
                    Section(header: Text("Events")){
                            SkeletonElement()
                                .frame(height: 300)
                                .listRowInsets(EdgeInsets())

                            SkeletonElement()
                                .frame(height: 44)
                                .listRowInsets(EdgeInsets())
                    }
                    Section{
                        SkeletonElement()
                            .frame(height: 44)
                            .listRowInsets(EdgeInsets())
                    }
                }
                .listSectionSpacing(12)
                .listStyle(.insetGrouped)
                .contentMargins(.top, 12, for: .scrollContent)
                .scrollDisabled(true)
                .frame(height: listHeight)
                .onScrollGeometryChange(for: CGFloat.self, of: \.contentSize.height) { _, newValue in
                    if newValue > 0 {
                        listHeight = newValue
                    }
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    SkeletonClubPage()
}
