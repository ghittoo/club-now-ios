//
//  NewPasswordViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 18/09/25.
//

import Foundation

extension NewPasswordView{
    
    @Observable
    class NewPasswordViewModel{
        let api_newPassword: URL
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        
        var password: String
        var verifyPassword: String
        var verificationCode: String
        var onSuccess: () async -> Void

        
        init(apiEndpoint: URL, verificationCode: String, onSuccess: @escaping () async -> Void){
            self.api_newPassword = apiEndpoint
            self.password = ""
            self.verifyPassword = ""
            self.verificationCode = verificationCode
            self.onSuccess = onSuccess
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_newPassword)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson([
                "newPassword": password,
                "securityCode": verificationCode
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
        
        func sendNewPassword() async -> Void {
            guard (isLoading == false) else { return }
            
            if let errorMessage = validate(){
                showError(errorMessage)
                return
            }

            isLoading = true

            do {
                try await fetch()
                await onSuccess()
                
            } catch {
                print(error)
                showError(error.localizedDescription)
            }

            isLoading = false
        }
        
        private func validate() -> String? {
            var error: AuthenticationError?
            
            if password == "" || verifyPassword == ""{
                error = .emptyFields
                
            } else if password.wholeMatch(of: Regex.password) == nil {
                error = .invalidPassword
             
            } else if verifyPassword.wholeMatch(of: Regex.password) == nil {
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
        
        private struct Payload: Codable {
            let newPassword: String
            let securityCode: Int
        }

    }
}
