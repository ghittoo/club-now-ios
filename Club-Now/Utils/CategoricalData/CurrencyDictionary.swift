//
//  CurrencyDictionary.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 04/09/25.
//

let currencyDictionary = [
    "U7RvngOBjXdVkUISbU81": Currency(id: "U7RvngOBjXdVkUISbU81", name: "Euro", symbol: "€"),
    "R9OM0qMoUznyrzlnU5sx": Currency(id: "R9OM0qMoUznyrzlnU5sx", name: "Dollar", symbol: "$"),
    "6Bdw1jXafTPmFJzqvOje": Currency(id: "6Bdw1jXafTPmFJzqvOje", name: "Pound", symbol: "£"),
]

struct Currency {
    let id: String
    let name: String
    let symbol: String
}
