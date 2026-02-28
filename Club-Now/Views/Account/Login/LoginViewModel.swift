//
//  LoginViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

import Foundation

extension LoginView{
    
    @Observable
    class LoginViewModel{
        private let api_login = URL(string: "\(URLs.backend)/api/Account/Autentication")!
        let api_verificationCode = URL(string: "\(URLs.backend)/api/Account/ConfirmAutentication")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        var showVerificationCodeSheet = false
        
        var email: String
        var password: String
        
        init(){
            self.email = ""
            self.password = ""
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_login)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = convertToJson([
                "email": self.email,
                "password": self.password
            ])
            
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
        
        func login() async -> Void {
            guard (isLoading == false) else { return }
            
            if let errorMessage = validate(){
                showError(errorMessage)
                return
            }

            do {
                isLoading = true
                try await fetch()
            
                showVerificationCodeSheet = true
                isLoading = false
                
            } catch {
                isLoading = false
                showError(error.localizedDescription)
            }
        }
        
        private func validate() -> String? {
            var error: AuthenticationError?
            
            if email == "" || password == "" {
                error = .emptyFields
                
            } else if email.wholeMatch(of: Regex.email) == nil {
                error = .invalidEmail
                
            } else if password.wholeMatch(of: Regex.password) == nil {
                error = .invalidPassword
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
