//
//  ArticleDetailCoordinator.swift
//  NEWSAPP
//
//  Created by RAM JI DUBEY on 17/09/25.
//

import UIKit
import Combine

final class ArticleDetailCoordinator: BaseCoordinator<Void> {
    private let navigationController: UINavigationController
    let article: Article
    init(navigationController: UINavigationController, article: Article) {
        self.article = article
        self.navigationController = navigationController
        super.init()
    }
    
    override func start() -> AnyPublisher<Void, Never> {
        let viewModel = ArticleDetailViewModel(article: article)
        let view = ArticleDetailView(viewModel: viewModel)
        let controller = HostingController(rootView: view)
        navigationController.pushViewController(controller, animated: true)
        
        viewModel.dismissEvent
            .sink {[weak self] _ in
                self?.navigationController.popViewController(animated: true)
            }
            .store(in: &subscribers)
        
        return viewModel.dismissEvent.eraseToAnyPublisher()
    }
}
