//
//  HomeViewModel.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 23/10/25.
//

import Combine
import SwiftUI

final class HomeViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    let actionEvent = PassthroughSubject<Post, Never>()
    @Published var searchText: String = ""
    @Published var posts: [Post] = []
    @Published var isFetching = false
    @Published var searchBarFocused: Bool = true
    @Published var isFavorite: Bool = false
    var isInitalFetch: Bool { posts.isEmpty }
    
    init() {
        fetchArticles()
    }
    
    func fetchArticles() {
        guard !isFetching else { return }
        isFetching = true
        APIService.shared.fetchPosts {[weak self] response in
            withAnimation(.easeInOut(duration: 2)) {
                DispatchQueue.main.async {
                    guard let self else { return }
                    switch response {
                    case .success(let data):
                        self.isFetching = false
                        self.posts = data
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
    
    func postDetail(_ post: Post) {
        actionEvent.send(post)
    }
    
    private func reset() {
        isFetching = false
        posts = []
    }
    
    func toggleFavorite(for post: Post) {
        isFavorite.toggle()
        if let index = self.posts.firstIndex(where: { $0.id == post.id }) {
            self.posts[index].isFavorite = isFavorite
        }
    }
    
    var favorites: [Post] {
        posts.filter { $0.isFavorite }
    }
}
