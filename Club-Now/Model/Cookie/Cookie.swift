//
//  Cookie.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/09/25.
//

import Foundation

struct Cookie: Codable{
    let allow: Bool
    let date: String

    init(allow: Bool){
        self.allow = allow
        self.date = Cookie.todayDate()
    }

    private static func todayDate() -> String{
        let date = Date()
        let formatter = ISO8601DateFormatter()
        return formatter.string(from: date)
    }
    
    static func saveCookiePreference(_ preference: Cookie) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(preference) {
            UserDefaults.standard.set(data, forKey: "cookie")
        }
    }
    
    static func loadCookiePreferences() -> Cookie? {
        if let data = UserDefaults.standard.data(forKey: "cookie") {
            let decoder = JSONDecoder()
            return try? decoder.decode(Cookie.self, from: data)
        }
        return nil
    }
}
