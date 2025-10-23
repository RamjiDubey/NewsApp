//
//  String + Extension.swift
//  NEWSAPP
//
//  Created by RAM JI DUBEY on 23/10/25.
//

import Foundation

extension String {
    func toReadableDate(
        inputFormat: ISO8601DateFormatter.Options = [.withInternetDateTime, .withFractionalSeconds],
        outputFormat: String = "dd MMM yyyy, h:mm a"
    ) -> String {
        
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = inputFormat
        
        let date = isoFormatter.date(from: self) ?? ISO8601DateFormatter().date(from: self)
        
        guard let date = date else { return self } 
        
        let formatter = DateFormatter()
        formatter.dateFormat = outputFormat
        formatter.locale = Locale.current
        
        return formatter.string(from: date)
    }
}
