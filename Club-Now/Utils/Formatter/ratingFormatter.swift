//
//  ratingFormatter.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 06/09/25.
//

func ratingFormatter(_ rating: Double) -> String {
    return "★ \(String(format: "%.2f", rating))"
}
