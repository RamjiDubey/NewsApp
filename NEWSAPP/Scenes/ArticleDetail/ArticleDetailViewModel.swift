//
//  ArticleDetailViewModel.swift
//  ShoppingCart
//

import Combine

final class ArticleDetailViewModel: ObservableObject {
    let dismissEvent = PassthroughSubject<Void, Never>()
    let context = PersistenceController.shared.container.viewContext
    @Published var isBookmarked: Bool
    @Published var article: Article
    
    init(article: Article) {
        self.article = PersistenceController.shared.fetchEntity(by: article.id) ?? article
        self.isBookmarked = article.isBookmarked
    }
    
    func backButtonTapped() {
        dismissEvent.send()
    }
    
    func bookmarkButtonTapped() {
        isBookmarked.toggle()
        article.isBookmarked = isBookmarked
        PersistenceController.shared.updateEntity(article: article)
    }
}
