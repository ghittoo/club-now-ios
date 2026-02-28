//
//  dateFormatter.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 23/08/25.
//

import Foundation

func stringToDate(_ isoDate: String) -> Date{
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd"
    
    return formatter.date(from: isoDate)!
}

/**
 Accepted format:  yyyy-mm-dd (2016-06-13)
 */
func dateFormatter(_ rawDate: String) -> String {
    let inputFormatter = DateFormatter()
    inputFormatter.dateFormat = "yyyy-MM-dd"
    
    guard let date = inputFormatter.date(from: rawDate) else {
        return "Invalid date"
    }
    
    let outputFormatter = DateFormatter()
    outputFormatter.locale = .autoupdatingCurrent
    outputFormatter.dateStyle = .short
    outputFormatter.timeStyle = .none
    
    // Force 4-digit year while respecting locale order and style
    var format = outputFormatter.dateFormat
    format = format!.replacingOccurrences(of: "yy", with: "yyyy")
    outputFormatter.dateFormat = format
    
    return outputFormatter.string(from: date)
}

/**
 Accepted format ISO8601: 2016-06-13T10:30:45Z.

 The function also performs an adaptation of the timezone form UTC to the local timezone of the user. 
 */
func isoDateFormatter(_ rawDate: String) -> String {
    let inputFormatter = ISO8601DateFormatter()
    inputFormatter.timeZone = TimeZone(identifier: "UTC")
    inputFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

    guard let date = inputFormatter.date(from: rawDate) else {
        return "Invalid date"
    }
    
    let outputFormatter = DateFormatter()
    outputFormatter.locale = .autoupdatingCurrent
    outputFormatter.dateStyle = .short
    outputFormatter.timeStyle = .none
    outputFormatter.timeZone = .autoupdatingCurrent
    
    // Force 4-digit year while respecting locale order and style
    var format = outputFormatter.dateFormat
    format = format!.replacingOccurrences(of: "yy", with: "yyyy")
    outputFormatter.dateFormat = format
    
    return outputFormatter.string(from: date)
}

extension Date {
    /**
    converts a date of type Date in a string with the YYYY-MM-DD format
     */
    func toString() -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withFullDate]
        
        return formatter.string(from: self)
    }
}
