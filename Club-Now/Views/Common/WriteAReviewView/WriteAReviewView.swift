//
//  ReviewAndRatingView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 28/08/25.
//

import SwiftUI

struct WriteAReviewView: View {
    @Environment(\.dismiss) private var dismiss
    @State var writeAReviewViewModel: WriteAReviewViewModel
        
    init(
        clubId: String,
        rating: Int?,
        review: String?,
        onSubmit: @escaping (Int, String?) -> Void
    ){
        self.writeAReviewViewModel = WriteAReviewViewModel(
            clubId: clubId,
            rating: rating,
            review: review,
            onSubmit: onSubmit
        )
    }
    
    var body: some View {
        NavigationStack {
            List {
                Section{
                    HStack{
                        Text("Tap to rate").foregroundStyle(.secondary)
                        
                        Spacer()
                        
                        HStack(spacing: 8) {
                            ForEach(1...5, id: \.self) { index in
                                Button {
                                    writeAReviewViewModel.rating = index
                                } label: {
                                    Image(systemName: writeAReviewViewModel.rating >= index ? "star.fill" : "star"
                                    )
                                    .foregroundStyle(writeAReviewViewModel.rating >= index ? .yellow : .gray
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                
                Section(header: Text("Review")){
                    TextField(
                        "Review",
                        text: $writeAReviewViewModel.review,
                        prompt: Text("Optional"),
                        axis: .vertical,
                    )
                    .frame(height: 250, alignment: .topLeading)
                }
                
            }
            .listSectionSpacing(12)
            .listStyle(.insetGrouped)
            .contentMargins(.top, 12, for: .scrollContent)
            .navigationTitle("Write a review")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") { dismiss() }
                }
                
                ToolbarItem(placement: .topBarTrailing){
                    if writeAReviewViewModel.isLoading{
                        ProgressView()
                        
                    } else {
                        Button("Done"){
                            Task{ await writeAReviewViewModel.sendRatingAndReview(dismiss: dismiss) }
                        }
                    }
                }
                
            }
            .alert("Error", isPresented: $writeAReviewViewModel.showErrorBanner){
                Button("Ok") {
                    writeAReviewViewModel.hideError()
                }
            } message: {
                if let errorMessage = writeAReviewViewModel.errorMessage{
                    Text(errorMessage)
                }
            }

        }
    }
}

#Preview {
    let clubId = "oifnef"
    //let rating = 4
    //let review = "Durante la mia vacanza in zona, tutti mi hanno consigliato il Blue Riviera. Non ha deluso: ottima accoglienza e musica internazionale!"
    
    WriteAReviewView(
        clubId: clubId,
        rating: nil,
        review: nil,
        onSubmit: { _, _ in }
    )
}
