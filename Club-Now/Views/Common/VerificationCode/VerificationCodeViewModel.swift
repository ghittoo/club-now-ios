//
//  VerificationCodeViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

import Foundation
import SwiftUI

extension VerificationCodeView{
    
    enum VerificationType{
        case check
        case token(email: String)
        case delete
    }
    
    @Observable
    class VerificationCodeViewModel{
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        
        private let authManager: AuthManager
        private var type: VerificationType
        private var apiEndpoint: URL
        var verificationCode: String
        var resendCode: () async -> Void
        private var onSuccess: (_ verificationCode: String) async -> Void
        
        init(
            authManager: AuthManager,
            type: VerificationType,
            apiEndpoint: URL,
            resendCode: @escaping () async -> Void,
            onSuccess: @escaping (_ verificationCode: String) async -> Void,
        ){
            self.authManager = authManager
            self.type = type
            self.apiEndpoint = apiEndpoint
            self.verificationCode = ""
            self.resendCode = resendCode
            self.onSuccess = onSuccess
        }
        
        private func fetchCheck() async throws -> Void {
            var req = URLRequest(url: apiEndpoint)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(verificationCode)
            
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
        
        private func fetchToken(email: String) async throws -> String {
            var req = URLRequest(url: apiEndpoint)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = convertToJson([
                "email": email,
                "securityCode": verificationCode,
            ])
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return httpResponse!.value(forHTTPHeaderField: "x-amzn-Remapped-authorization")!
                            
            } else if let errorText = String(data: data, encoding: .utf8){
                throw NetworkError.custom("\(errorText), status code: \(String(describing: httpResponse!.statusCode))")
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        private func fetchDelete() async throws -> Void {
            var req = URLRequest(url: apiEndpoint)
            req.httpMethod = "Delete"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson(verificationCode)
            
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
        
        func authenticate(dismiss: DismissAction) async -> Void {
            guard !isLoading else { return }
            
            if let errorMessage = validate(){
                showError(errorMessage)
                return
            }

            isLoading = true

            do {
                switch type{
                    case .check:
                        try await fetchCheck()
                
                    case .token(let email):
                        let sessionId = try await fetchToken(email: email)
                        await authManager.login(sessionId)
                    
                    case .delete:
                        try await fetchDelete()
                }
                
                await onSuccess(verificationCode)
                await dismiss()
                
            } catch {
                showError(error.localizedDescription)
            }

            isLoading = false
        }
        
        private func validate() -> String? {
            var error: AuthenticationError?
            
            if verificationCode.wholeMatch(of: Regex.verificationCode) == nil {
                error = .invalidVerificationCode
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
