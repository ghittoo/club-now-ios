//
//  UserViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 10/09/25.
//

import Foundation

extension UserView{

    @Observable
    class UserViewModel{
        private var api_fetchUserData = URL(string: "\(URLs.backend)/api/Account/GetUserInfo")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?

        var userRecap: UserRecap?

        init(){
            userRecap = nil
        }
        
        private func fetch() async throws -> UserRecap {
            var req = URLRequest(url: api_fetchUserData)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(UserRecap.self, from: data)
            
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadUserData() async -> Void {
            guard (isLoading == false) else { return }

            isLoading = true

            do {
                userRecap = try await fetch()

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
