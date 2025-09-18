//
//  NewsResponse.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 15/09/25.
//

import Foundation

struct NewsResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}

struct Article: Codable, Identifiable {
    let source: Source?
    let author: String?
    let title: String?
    let description: String?
    let url: String?
    let urlToImage: String?
    let publishedAt: String?
    let content: String?
    var isBookmarked: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case source, author, title, description, url, urlToImage, publishedAt, content
    }
    
    var id: String { url ?? UUID().uuidString }
}
struct Source: Codable {
    let id: String?
    let name: String?
}

