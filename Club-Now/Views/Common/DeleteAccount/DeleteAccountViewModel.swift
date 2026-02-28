//
//  DeleteAccountViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import Foundation

extension DeleteAccountView{
    
    @Observable
    class DeleteAccountViewModel{
        private let api_sendVerificationCode = URL(string: "\(URLs.backend)/api/Account/SendSecurityCode")!
        let api_checkVerificationCode = URL(string: "\(URLs.backend)/api/Account/DeleteAccount")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        var showVerificationCodeSheet = false
        
        var delete: String
        
        init(){
            self.delete = ""
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_sendVerificationCode)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            
            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func sendCode() async -> Void {
            guard !isLoading else { return }
            
            if let errorMessage = validate(){
                showError(errorMessage)
                return
            }
            
            isLoading = true

            do {
                try await fetch()
                showVerificationCodeSheet = true
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        private func validate() -> String? {
            var error: AuthenticationError?
            
            if delete == ""{
                error = .emptyFields
                
            } else if delete != "Delete" {
                error = .invalidDelete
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
    }
}
