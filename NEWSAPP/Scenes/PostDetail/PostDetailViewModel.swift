//
//  ArticleDetailViewModel.swift
//  NewsApp
//

import Combine

final class PostDetailViewModel: ObservableObject {
    let dismissEvent = PassthroughSubject<Void, Never>()
    @Published var isFavorite: Bool
    @Published var post: Post
    
    init(post: Post) {
        self.post = post
        self.isFavorite = post.isFavorite
    }
    
    func backButtonTapped() {
        dismissEvent.send()
    }
    
    func favoriteButtonTapped() {
        isFavorite.toggle()
        post.isFavorite = isFavorite
    }
}
