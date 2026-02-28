//
//  OpeningHoursView.swift
//  Club-Now
//
//  Created by Michele Ghittoni on 23/08/25.
//

import SwiftUI

struct OpeningHoursView: View {
    let hours: [Hours]
    
    var body: some View {
        ForEach(hours) { hour in
            HStack{
                if hour.opening != nil && hour.closure != nil {
                    VStack{
                        Text(dayDictionary[hour.day]!)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.secondary)
                    
                    VStack(alignment: .leading){
                        Text("\(hour.opening!) - \(hour.closure!)").fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                } else {
                    VStack{
                        Text(dayDictionary[hour.day]!)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.secondary)

                    VStack{
                        Text("Closed").fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
    }
}

#Preview {
    let hours: [Hours] = [
        Hours(day: "HZqbYtHyyhB77052MNrT", opening: "23:00", closure: "04:30"),
        Hours(day: "DUSx7VTSpFZocTAwbZwI", opening: nil, closure: nil),
        Hours(day: "Z4UBRR3zMQWg1DBUDqTQ", opening: nil, closure: nil),
        Hours(day: "rIWTJcKSq8w2FmmGuvQ0", opening: nil, closure: nil),
        Hours(day: "objQQRL22N0RNgjjL3Nc", opening: "23:00", closure: "04:30"),
        Hours(day: "1x68SdcvwBEOmQNHObRy", opening: "23:00", closure: "04:30"),
        Hours(day: "0sFHBda5mFdTVoyOVjkI", opening: "23:00", closure: "04:30"),
    ]

    OpeningHoursView(hours: hours)
}
