//
//  Description.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 06/09/25.
//

import SwiftUI

struct TextSheetView: View {
    @Environment(\.dismiss) private var dismiss
    let title: String
    let text: String
    
    var body: some View {
        NavigationStack {
            List {
                Text(text)
                    .foregroundStyle(.secondary)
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
