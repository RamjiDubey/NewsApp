//
//  HomeCoordinator.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 15/09/25.
//

import UIKit
import Combine

final class HomeCoordinator: BaseCoordinator<Void> {
    private let navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
        super.init()
    }
    
    override func start() -> AnyPublisher<Void, Never> {
        let viewModel = HomeViewModel()
        let view = HomeScreenView(viewModel: viewModel)
        let controller = HostingController(rootView: view)
        navigationController.setViewControllers([controller], animated: true)
        
        viewModel.actionEvent.sink {[weak self] article in
            self?.coordinateToArticleDetail(article)
        }
        .store(in: &subscribers)
        
        return Empty<Void, Never>(completeImmediately: false).eraseToAnyPublisher()
    }
    
    private func coordinateToArticleDetail(_ article: Article) {
        let coordinator = ArticleDetailCoordinator(navigationController: navigationController, article: article)
        coordinate(to: coordinator)
            .sink(receiveValue: {})
            .store(in: &subscribers)
    }
}
