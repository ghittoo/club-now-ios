//
//  ReviewAndRatingViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 28/08/25.
//

import Foundation
import SwiftUI

extension WriteAReviewView{
    
    @Observable
    class WriteAReviewViewModel{
        private let api_sendRatingAndReview = URL(string: "\(URLs.backend)/api/Account/AddReview")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        
        let clubId: String
        var rating: Int
        var review: String
        var onSubmit: (Int, String?) -> Void

        init(
            clubId: String,
            rating: Int?,
            review: String?,
            onSubmit: @escaping (Int, String?) -> Void
        ){
            self.clubId = clubId
            self.onSubmit = onSubmit

            if let rat = rating {
                self.rating = rat
            } else {
                self.rating = 0
            }
            
            if let rev = review {
                self.review = rev
            } else {
                self.review = ""
            }
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_sendRatingAndReview)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(getPayload())

            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else if let errorText = String(data: data, encoding: .utf8){
                throw NetworkError.custom("\(errorText), status code: \(String(describing: httpResponse!.statusCode))")
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func sendRatingAndReview(dismiss: DismissAction) async -> Void {
            guard (isLoading == false) else { return }

            if let errorMessage = validate(){
                showError(errorMessage)
                return
            }

            isLoading = true

            do{
                try await fetch()
                onSubmit(rating, review)
                await dismiss()
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        private func validate() -> String? {
            var error: ReviewError?
            
            if rating < 1 || rating > 5 {
                error = .invalidRating
            }
            
            if let message = error?.message {
                return message
            }
            
            return nil
        }
        
        func showError(_ message: String) -> Void {
            self.errorMessage = message
            self.showErrorBanner = true
        }

        func hideError() -> Void {
            self.errorMessage = nil
            self.showErrorBanner = false
        }
        
        private struct Payload: Codable {
            let clubId: String
            let rating: Int
            let review: String?
        }
        
        private func getPayload() -> Payload {
            return Payload(
                clubId: self.clubId,
                rating: self.rating,
                review: self.review,
            )
        }
    }
}
