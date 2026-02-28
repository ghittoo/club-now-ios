//
//  userReviewsViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 22/09/25.
//

import Foundation

extension UserReviewsView{
    
    @Observable
    class UserReviewsViewModel{
        private let api_getReviews = URL(string: "\(URLs.backend)/api/Club/Reviews")!
        private let api_editReview = URL(string: "\(URLs.backend)/api/")!
        private let api_deleteReview = URL(string: "\(URLs.backend)/api/Account/DeleteReview")!

        var isLoading = false
        var hasMoreToLoad = true
        var showErrorBanner = false
        var errorMessage: String?
        
        var reviews: [UserReview] = []
        
        private func fetchGetReview() async throws -> [UserReview]? {
            var req = URLRequest(url: api_getReviews)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(reviews.map { $0.clubId })
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse

            if httpResponse?.statusCode == 204 {
                return nil
                
            } else if httpResponse?.statusCode == 200 {
                let decodedData = try JSONDecoder().decode([UserReview].self, from: data)
                return decodedData
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        private func fetchEditReview(clubId: String) async throws -> Void {
            var req = URLRequest(url: api_editReview)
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
        
        private func fetchDeleteReview(clubId: String) async throws -> Void {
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
        
        func loadReviews() async -> Void {
            guard !isLoading && hasMoreToLoad else { return }
            isLoading = true

            do {
                if let fetchedReviews = try await fetchGetReview(){
                    reviews.append(contentsOf: fetchedReviews)

                    if fetchedReviews.count < ElementsPerFetch.reviewCard{
                        hasMoreToLoad = false
                    }
                } else {
                    hasMoreToLoad = false
                }
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func editReview(clubId: String) async -> Void {
            guard !isLoading else { return }
            isLoading = true

            do {
                try await fetchEditReview(clubId: clubId)
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func deleteReview(clubId: String) async -> Void {
            guard !isLoading else { return }
            isLoading = true

            do {
                try await fetchDeleteReview(clubId: clubId)
                reviews = reviews.filter { $0.clubId != clubId }
                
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
