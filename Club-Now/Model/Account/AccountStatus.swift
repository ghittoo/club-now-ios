//
//  AccountStatus.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 28/08/25.
//

/**
 * Role:
 * 0, rapperesenta uno user
 * 1, rapperesenta un owner
 *
 * Club: contiene lo stato del club
 */
struct AccountStatus: Codable {
    let role: Int
    //let user: null
    let club: ClubStatus?
}
