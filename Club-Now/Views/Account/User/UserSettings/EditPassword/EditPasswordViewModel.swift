//
//  EditPasswordViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import Foundation

extension EditPasswordView{
    
    @Observable
    class EditPasswordViewModel{
        private let api_sendNewPassword = URL(string: "\(URLs.backend)/api/Account/UserModifyPassword")!
        let api_checkVerificationCode = URL(string: "\(URLs.backend)/api/Account/UserConfirmModifyPassword")!

        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        var showVerificationCodeSheet = false
        
        var newPassword: String
        var verifyNewPassword: String
        
        init(){
            self.newPassword = ""
            self.verifyNewPassword = ""
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_sendNewPassword)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(newPassword)
            
            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func sendNewPassword() async -> Void {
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
                print(error)
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        private func validate() -> String? {
            var error: AuthenticationError?
            
            if newPassword == "" || verifyNewPassword == "" {
                error = .emptyFields
                
            } else if newPassword.wholeMatch(of: Regex.password) == nil {
                error = .invalidPassword
                
            } else if newPassword != verifyNewPassword {
                error = .passwordMismatch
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
