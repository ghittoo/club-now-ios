//
//  NetworkError.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 15/08/25.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case noData
    case custom(String)
    
    var localizedDescription: String {
        switch self{
            case .custom(let message):
                return message
            
            case .invalidURL:
                return "Invalid URL"
        
            case .noData:
                return "No Data"
        }
    }
    
}
