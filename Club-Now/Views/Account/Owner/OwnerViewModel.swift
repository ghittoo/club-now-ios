//
//  OwnerViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 10/09/25.
//

import Foundation

extension OwnerView{

    @Observable
    class OwnerViewModel{
        private var api_fetchUserData = URL(string: "\(URLs.backend)/api/Account/GetOwnerInfo")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?

        var ownerRecap: OwnerRecap?

        init(){
            ownerRecap = nil
        }
        
        private func fetch() async throws -> OwnerRecap {
            var req = URLRequest(url: api_fetchUserData)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(OwnerRecap.self, from: data)
            
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadOwnerData() async -> Void {
            guard (isLoading == false) else { return }
            
            do {
                isLoading = true
                ownerRecap = try await fetch()
                isLoading = false

            } catch {
                isLoading = false
                showError(error.localizedDescription)
            }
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
