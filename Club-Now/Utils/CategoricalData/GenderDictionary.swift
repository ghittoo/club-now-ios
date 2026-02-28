//
//  GenderDictionary.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 14/09/25.
//

let genderDictionary = [
    "z47uDfUB0G2j8rFfGbla": Gender(id: "z47uDfUB0G2j8rFfGbla", name: "Man"),
    "9DcjTwt0qoo2W0SNMhoC": Gender(id: "9DcjTwt0qoo2W0SNMhoC", name: "Woman"),
    "iBgnQgEbmOV5RzqdOLNh": Gender(id: "iBgnQgEbmOV5RzqdOLNh", name: "Other"),
    "ysFyhvv1riPrmbfQcV9W": Gender(id: "ysFyhvv1riPrmbfQcV9W", name: "Not specified"),
]

struct Gender: Identifiable{
    let id: String
    let name: String
}
