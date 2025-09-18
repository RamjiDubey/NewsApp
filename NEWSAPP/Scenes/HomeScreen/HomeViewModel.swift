//
//  HomeViewModel.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 15/09/25.
//

import Combine
import SwiftUI

final class HomeViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    let actionEvent = PassthroughSubject<Article, Never>()
    @Published var searchText: String = ""
    @Published var articles: [Article] = []
    @Published var isFetching = false
    @Published var searchBarFocused: Bool = true
    var isInitalFetch: Bool { articles.isEmpty }
    
    init() {
        fetchArticles()
    }
    
    func fetchArticles() {
        guard !isFetching else { return }
        isFetching = true
        APIService.shared.fetchArticles {[weak self] response in
            withAnimation(.easeInOut(duration: 2)) {
                DispatchQueue.main.async {
                    guard let self else { return }
                    switch response {
                    case .success(let data):
                        self.isFetching = false
                        self.articles = data
                    case .failure(let error):
                        self.isFetching = false
                        print("\(error)")
                    }
                }
            }
        }
    }
    
    func onRefresh() {
        searchText = ""
        searchBarFocused = false
        reset()
        fetchArticles()
    }
    
    func updateSearchBar(focused: Bool) {
        withAnimation(.easeInOut(duration: 0.1)) {
            searchBarFocused = focused
        }
    }
    
    func articleDetail(_ article: Article) {
        actionEvent.send(article)
    }
    
    private func reset() {
        isFetching = false
        articles = []
    }
}
