//
//  AuthenticationError.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

enum AuthenticationError{
    case emptyFields
    case invalidEmail
    case emailMismatch
    case invalidPassword
    case passwordMismatch
    case invalidName
    case invalidSurname
    case invalidGender
    case tooOld
    case terms
    case invalidVerificationCode
    case invalidDelete
    
    var message: String?{
        switch self {
            case .emptyFields:
                return "All fields must be filled out"
            
            case .invalidEmail:
                return "Invalid email address"
            
            case .emailMismatch:
                return "Email addresses do not match"
        
            case .invalidPassword:
                return "Invalid password"
            
            case .passwordMismatch:
                return "Passwords do not match"
            
            case .invalidName:
                return "Special characters and numbers cannot be used in the name"
            
            case .invalidSurname:
                return "Special characters and numbers cannot be used in the name"
            
            case .invalidGender:
                return "Invalid gender"
            
            case .tooOld:
                return "Birth year must be \(oldestAllowedBirthYear) or later"
            
            case .terms:
                return "You must accept terms and conditions"
            
            case .invalidVerificationCode:
                return "Invalid verification code"
            
            case .invalidDelete:
                return "Invalid input, type \"Delete\" to delete your account"
        }
    }
    
}
