//
//  EditEmailViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import Foundation

extension EditEmailView{
    
    @Observable
    class EditEmailViewModel{
        private let api_sendNewEmail = URL(string: "\(URLs.backend)/api/Account/UserModifyEmail")!
        let api_checkVerificationCode = URL(string: "\(URLs.backend)/api/Account/UserConfirmModifyEmail")!

        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        var showVerificationCodeSheet = false
        
        var email: String
        var verifyEmail: String
        
        init(){
            self.email = ""
            self.verifyEmail = ""
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_sendNewEmail)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(email)
            
            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func sendNewEmail() async -> Void {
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
            
            if email == "" || verifyEmail == "" {
                error = .emptyFields
                
            } else if email.wholeMatch(of: Regex.email) == nil {
                error = .invalidEmail
                
            } else if email != verifyEmail {
                error = .emailMismatch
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
