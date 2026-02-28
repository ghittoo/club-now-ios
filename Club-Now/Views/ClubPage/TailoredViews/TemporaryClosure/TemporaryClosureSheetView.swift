//
//  TemporaryClosureSheetView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 07/09/25.
//

import SwiftUI

struct TemporaryClosureSheetView: View {
    @Environment(\.dismiss) private var dismiss
    let title: String
    let start: String
    let end: String
    let text: String
    
    var body: some View {
        NavigationStack {
            List {
                Section{
                    HStack{
                        Text("Start").foregroundStyle(.secondary)
                        Spacer()
                        Text(dateFormatter(start)).fontWeight(.semibold)
                    }
                    
                    HStack{
                        Text("End").foregroundStyle(.secondary)
                        Spacer()
                        Text(dateFormatter(end)).fontWeight(.semibold)
                    }
                }
                
                Section("Message"){
                    Text(text).foregroundStyle(.secondary)
                }
            }
            .listSectionSpacing(12)
            .listStyle(.insetGrouped)
            .contentMargins(.top, 12, for: .scrollContent)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") { dismiss() }
                }
            }
        }
    }
}
