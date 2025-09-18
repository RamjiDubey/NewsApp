//
//  APIService.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 15/09/25.
//

import Foundation

final class APIService {
    static let shared = APIService()
    
    func fetchArticles(completion: @escaping (Result<[Article], Error>) -> Void) {
        guard let url = URL(string: "https://newsapi.org/v2/everything?q=apple&from=2025-09-14&to=2025-09-14&sortBy=popularity&apiKey=e837a33851dc48e99918c9b748e2596f") else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error {
                let storedArticles = PersistenceController.shared.fetchArticlesFromCoreData()
                if !storedArticles.isEmpty {
                    DispatchQueue.main.async {
                        completion(.success(storedArticles))
                    }
                } else {
                    DispatchQueue.main.async {
                        completion(.failure(error))
                    }
                }
                return
            }

            guard let data else {
                let storedArticles = PersistenceController.shared.fetchArticlesFromCoreData()
                if !storedArticles.isEmpty {
                    DispatchQueue.main.async {
                        completion(.success(storedArticles))
                    }
                } else {
                    DispatchQueue.main.async {
                        completion(.failure(NSError(domain: "NoData", code: 0, userInfo: nil)))
                    }
                }
                return
            }

            do {
                let response = try JSONDecoder().decode(NewsResponse.self, from: data)
                DispatchQueue.main.async {
                    PersistenceController.shared.saveArticlesToCoreData(response.articles)
                    print("\(response.articles.count)")
                    completion(.success(response.articles))
                    
                }
            } catch {
                print("Decoding failed: \(error.localizedDescription)")
                // Fallback to Core Data
                let storedArticles = PersistenceController.shared.fetchArticlesFromCoreData()
                if !storedArticles.isEmpty {
                    DispatchQueue.main.async {
                        completion(.success(storedArticles))
                    }
                } else {
                    DispatchQueue.main.async {
                        completion(.failure(error))
                    }
                }
            }
        }.resume()
    }
}
