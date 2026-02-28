//
//  priceFormatter.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 06/09/25.
//

import Foundation

func priceFormatter(_ price: Double) -> String {
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    formatter.minimumFractionDigits = 0
    formatter.maximumFractionDigits = 2
    
    let isInteger = floor(price) == price
    
    if isInteger {
        formatter.maximumFractionDigits = 0
        
    } else {
        formatter.minimumFractionDigits = 2
    }
    
    return formatter.string(from: NSNumber(value: price)) ?? "\(price)"
}
