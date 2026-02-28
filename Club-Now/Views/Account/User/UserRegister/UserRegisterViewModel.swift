//
//  UserRegisterViewModel.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/09/25.
//

import Foundation

extension UserRegisterView{
    
    @Observable
    class UserRegisterViewModel{
        private let api_login = URL(string: "\(URLs.backend)/api/Account/UserRegistration")!
        let api_verificationCode = URL(string: "\(URLs.backend)/api/Account/UserConfirmRegistration")!

        var isLoading = false
        var showErrorBanner = false
        var errorMessage: String?
        var showVerificationCodeSheet = false
        
        var email: String
        var verifyEmail: String
        var password: String
        var verifyPassword: String
        var name: String
        var surname: String
        var gender: String
        var date: Date
        var terms: Bool
        
        init(){
            self.email = ""
            self.verifyEmail = ""
            self.password = ""
            self.verifyPassword = ""
            self.name = ""
            self.surname = ""
            self.gender = ""
            self.date = Date()
            self.terms = false
        }
        
        private func fetch() async throws -> Void {
            var req = URLRequest(url: api_login)
            req.httpMethod = "POST"
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = convertToJson([
                "email": self.email,
                "password": self.password,
                "name": self.name,
                "surname": self.surname,
                "gender": self.gender,
                "dateOfBirth": self.date.toString(),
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
        
        func register() async -> Void {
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
            
            if email == "" ||
                verifyEmail == "" ||
                password == "" ||
                verifyPassword == "" ||
                name == "" ||
                surname == "" ||
                gender == ""
            {
                error = .emptyFields
                
            } else if email.wholeMatch(of: Regex.email) == nil {
                error = .invalidEmail
                
            } else if email != verifyEmail {
                error = .emailMismatch
                
            } else if password.wholeMatch(of: Regex.password) == nil {
                error = .invalidPassword
                
            } else if password != verifyPassword {
                error = .passwordMismatch
            
            } else if name.wholeMatch(of: Regex.nameSurname) == nil {
                error = .invalidName
            
            } else if surname.wholeMatch(of: Regex.nameSurname) == nil {
                error = .invalidSurname
                
            } else if !genderDictionary.keys.contains(gender) {
                error = .invalidGender
                
            } else if Calendar.current.component(.year, from: date) < oldestAllowedBirthYear {
                error = .tooOld
                
            } else if terms == false {
                error = .terms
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
