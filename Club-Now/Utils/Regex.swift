//
//  Regex.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 09/09/25.
//

struct Regex{
    static let email = /\b[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}\b/;
    
    static let password = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@\-$!%*?&])[A-Za-z\d@\-$!%*?&]{8,32}$/;
    
    static let verificationCode = /^\d{6}$/;
    
    static let nameSurname = /^([\p{L}'][ \p{L}'-]*)+$/;
    
    static let prices = /^\d+([.,]\d+)?$/;
    
    static let minimumMaximumParticipants = /^\d+$/;
}
