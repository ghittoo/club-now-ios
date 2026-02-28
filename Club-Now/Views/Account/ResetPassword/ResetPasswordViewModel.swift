//
//  ResetPasswordViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 18/09/25.
//

import Foundation

extension ResetPasswordView{
    
    @Observable
    class ResetPasswordViewModel{
        private let api_sendVerificationCode = URL(string: "\(URLs.backend)/api/Account/ResetPasswordStep1")!
        let api_checkVerificationCode = URL(string: "\(URLs.backend)/api/Account/ResetPasswordStep2")!
        let api_newPassword = URL(string: "\(URLs.backend)/api/Account/ResetPasswordStep3")!
        
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        var showVerificationCodeSheet = false
        
        /*
         Step 1: sending the code to the email address and verify it through the sheet
         Step 2: entering the new password
         */
        var step: Int
        var email: String
        var verificationCode: String
        
        init(){
            self.step = 1
            self.email = ""
            self.verificationCode = ""
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_sendVerificationCode)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = convertToJson(self.email)
            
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
        
        func sendVerificationCode() async -> Void {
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
            
            if email == ""{
                error = .emptyFields
                
            } else if email.wholeMatch(of: Regex.email) == nil {
                error = .invalidEmail
                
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
