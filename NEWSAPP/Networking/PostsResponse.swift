//
//  NewsResponse.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 23/10/25.
//

import Foundation

struct Post: Identifiable, Codable, Equatable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
    var isFavorite: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case userId, id, title, body
    }
}
