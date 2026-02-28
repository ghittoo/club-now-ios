//
//  AuthManagement.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 11/09/25.
//

import Foundation
import KeychainAccess

@Observable
class AuthManager{
    var isLoading: Bool = false
    var accountStatus: AccountStatus?
    
    init() {
        Task{ await check() }
    }
    
    func check() async -> Void {
        guard !isLoading else { return }
        
        guard AuthManager.getSessionId() != nil else {
            accountStatus = nil
            return
        }
        
        isLoading = true
                
        do{
            if let status = try await fetchUserStatus(){
                accountStatus = status

            } else {
                accountStatus = nil
                AuthManager.deleteSessionId()
            }
                        
        } catch {
            print("An error occurred while trying to retrive the status of the account: \(error)")
        }
        
        isLoading = false
    }
    
    func login(_ sessionId: String) async -> Void {
        guard !isLoading && accountStatus == nil else { return }
        
        AuthManager.setSessionId(sessionId)
        await self.check()
    }
    
    func logout() async -> Void {
        guard !isLoading && accountStatus != nil else { return }
        isLoading = true
        
        do{
            try await fetchLogout()
            accountStatus = nil
            AuthManager.deleteSessionId()
            
            isLoading = false
            
        } catch {
            //Nothing happens if an error occurs during the logout fetch call, the user remains logged in
            isLoading = false
        }
    }
    
    func deleteAccount() -> Void {
        guard !isLoading && accountStatus != nil else { return }
        isLoading = true
        
        accountStatus = nil
        AuthManager.deleteSessionId()

        isLoading = false
    }
    
    static func setSessionId(_ sessionId: String) -> Void {
        let keychain = Keychain(service: "com.club-now.session")
        
        do {
            try keychain.set(sessionId, key: "sessionId")
            
        } catch let error {
            print("An error occurred while setting the sessionId: \(error)")
        }
    }
    
    static func getSessionId() -> String? {
        let keychain = Keychain(service: "com.club-now.session")
        
        do {
            if let sessionID = try keychain.get("sessionId") {
                return sessionID
                
            } else {
                return nil
            }
            
        } catch let error {
            print("An error occurred while recovering the sessionId: \(error)")
            return nil
        }
    }
    
    static func deleteSessionId() -> Void {
        let keychain = Keychain(service: "com.club-now.session")
        
        do {
            if AuthManager.getSessionId() != nil {
                try keychain.remove("sessionId")
            }
            
            return

        } catch {
            print("An error occurred while deleting the sessionId: \(error)")
        }
    }
    
    private func fetchUserStatus() async throws -> AccountStatus? {
        let api_verifyToken = URL(string: "\(URLs.backend)/api/Account/ValidateSessionId")!
        let sessionId = AuthManager.getSessionId()
        
        guard (sessionId != nil) else { return nil }
        
        var req = URLRequest(url: api_verifyToken)
        req.httpMethod = "GET"
        req.setValue("accept", forHTTPHeaderField: "application-json")
        req.setValue(sessionId, forHTTPHeaderField: "Authorization")

        let (data, response) = try await URLSession.shared.data(for: req)
        let httpResponse = response as? HTTPURLResponse

        if httpResponse?.statusCode == 200 {
            return try JSONDecoder().decode(AccountStatus.self, from: data)
            
        } else if httpResponse?.statusCode == 401 {
            return nil // token rigged or expired
            
        } else {
            throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
        }
    }
    
    private func fetchLogout() async throws -> Void {
        let api_verifyToken = URL(string: "\(URLs.backend)/api/Account/Logout")!
        let sessionId = AuthManager.getSessionId()
        
        guard (sessionId != nil) else { return }
        
        var req = URLRequest(url: api_verifyToken)
        req.httpMethod = "DELETE"
        req.setValue("accept", forHTTPHeaderField: "application-json")
        req.setValue(sessionId, forHTTPHeaderField: "Authorization")

        let (_, response) = try await URLSession.shared.data(for: req)
        let httpResponse = response as? HTTPURLResponse

        if httpResponse?.statusCode == 200 {
            return
            
        } else {
            throw NetworkError.custom("An error occurred, status code: \(String(describing: httpResponse?.statusCode))")
        }
    }
}
