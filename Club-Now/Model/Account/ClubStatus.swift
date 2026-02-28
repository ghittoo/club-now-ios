//
//  ClubStatus.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 28/08/25.
//

/**
 * RegistrationStep:
 * Indica l'ultimo step di registrazione completato dal club. 0 significa che non
 * ne ha completato ancora neanche uno.
 *
 * IsVerified:
 * Indica se il club è già stato verificato (approvato) o no
 */
struct ClubStatus: Codable {
    let registrationStep: Int
    let isVerified: Bool
}
