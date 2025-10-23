//
//  HomeCoordinator.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 23/10/25.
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
        
        viewModel.actionEvent.sink {[weak self] post in
            self?.coordinateToPostDetail(post)
        }
        .store(in: &subscribers)
        
        return Empty<Void, Never>(completeImmediately: false).eraseToAnyPublisher()
    }
    
    private func coordinateToPostDetail(_ post: Post) {
        let coordinator = PostDetailCoordinator(navigationController: navigationController, post: post)
        coordinate(to: coordinator)
            .sink(receiveValue: {})
            .store(in: &subscribers)
    }
}
