//
//  EditInformationViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 19/09/25.
//

import Foundation

extension EditPersonalInformationView{
    
    @Observable
    class EditPersonalInformationViewModel{
        private let api_getInfo = URL(string: "\(URLs.backend)/api/Account/GetUserInfo")!
        private let api_sendInfo = URL(string: "\(URLs.backend)/api/Account/UserModifyInfo")!

        var isLoadingInPage = true
        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        
        var name: String
        var surname: String
        
        init() {
            self.name = ""
            self.surname = ""
        }
        
        private func fetchLoadInPage() async throws -> PersonalInformation {
            var req = URLRequest(url: api_getInfo)
            req.httpMethod = "GET"
            req.setValue("application/json", forHTTPHeaderField: "Accept")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            
            let (data, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return try JSONDecoder().decode(PersonalInformation.self, from: data)
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        private func fetchSend() async throws -> Void {
            var req = URLRequest(url: api_sendInfo)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.setValue(AuthManager.getSessionId(), forHTTPHeaderField: "Authorization")
            req.httpBody = convertToJson([
                "name": name,
                "surname": surname
            ])
            
            let (_, response) = try await URLSession.shared.data(for: req)
            let httpResponse = response as? HTTPURLResponse
            
            if httpResponse?.statusCode == 200 {
                return
                
            } else {
                throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
            }
        }
        
        func loadInPage() async -> Void {
            guard !isLoading else { return }
            
            isLoading = true

            do {
                let personalInformation = try await fetchLoadInPage()
                name = personalInformation.name
                surname = personalInformation.surname
                
                isLoadingInPage = false
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        func sendInfo(onSuccess: () -> Void) async -> Void {
            guard !isLoading else { return }
            
            if let errorMessage = validate(){
                showError(errorMessage)
                return
            }
            
            isLoading = true

            do {
                try await fetchSend()
                onSuccess()
                
            } catch {
                showError(error.localizedDescription)
            }
            
            isLoading = false
        }
        
        private func validate() -> String? {
            var error: AuthenticationError?
            
            if name == "" || surname == "" {
                error = .emptyFields
                
            } else if name.wholeMatch(of: Regex.nameSurname) == nil {
                error = .invalidName
                
            } else if surname.wholeMatch(of: Regex.nameSurname) == nil {
                error = .invalidSurname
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
