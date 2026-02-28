//
//  ReviewError.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 03/09/25.
//

enum ReviewError{
    case emptyFields
    case invalidRating
    
    var message: String?{
        switch self {
            case .emptyFields:
                return "You must rate the club"
            
            case .invalidRating:
                return "Invalid rating"
        }
    }
    
}
