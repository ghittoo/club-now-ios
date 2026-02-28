//
//  ConvertToJson.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 08/08/25.
//
import SwiftUI

func convertToJson<T: Codable>(_ object: T) -> Data? {
    do {
        let encoder = JSONEncoder()
        let jsonData = try encoder.encode(object)

        return jsonData
        
    } catch {
        print("An error occurred durng the conversion to json: \(error)")
        return nil
    }
}
