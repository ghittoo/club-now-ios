//
//  global.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/08/25.
//

import Foundation

/**
 * Numero di card che vengono richieste al server ogni volta che l'utente scrolla (questo numero è
 * usato solo per effettuare dei controlli e non per cambiare il numero di dati richiesti al server).
 */
struct ElementsPerFetch{
    static let clubCard = 12
    static let eventCard = 10
    static let favoriteCard = 4
    static let reviewCard = 4
    static let manageEventCard = 10
}

/**
 * Url utilizzati nel sito
 */
struct URLs{
    private enum Backend: String {
        case production = ""
        case testing = ""
    }
    
    private enum Assets: String {
        case production = ""
    }
    
    /**
     * Url Backend
     */
    static let backend = Backend.production.rawValue
    
    /**
     * Url cloudflare r2 bucker
     */
    static let assets = Assets.production.rawValue
}

let cardSpacing: CGFloat = 25

/**
 * Minimum number of seconds that must pass between the re-send of verification codes.
 *
 * It is actually setted to 60 seconds but when the verification code page is opened it is immediately clickable
 */
let resendVerificationCodeInterval = 60

let oldestAllowedBirthYear = 1940
