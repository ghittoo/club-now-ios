//
//  ManageReviewCardViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 30/08/25.
//

import Foundation

extension ManageReviewCardView{
    
    @Observable
    class ManageReviewCardViewModel{
        private let api_deleteReview = URL(string: "\(URLs.backend)/api/Account/DeleteReview")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        
        var clubId: String
        let image: String?
        let name: String
        var date: String
        var rating: Int
        var review: String?
        let onDelete: () -> Void
        
        init(
            clubId: String,
            image: String?,
            name: String,
            date: String,
            rating: Int,
            review: String?,
            onDelete: @escaping () -> Void,
        ){
            self.clubId = clubId
            self.image = image
            self.name = name
            self.date = date
            self.rating = rating
            self.review = review
            self.onDelete = onDelete
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_deleteReview)
            req.httpMethod = "DELETE"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(clubId)

            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func deleteReview() async throws -> Void {
            guard (isLoading == false) else { return }

            isLoading = true
            
            do {
                try await fetch()
                onDelete()
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func showError(_ message: String) -> Void {
            self.errorMessage = message
            self.showErrorBanner = true
        }

        func hideError() -> Void {
            self.errorMessage = nil
            self.showErrorBanner = false
        }
        
    }
}
