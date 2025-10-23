//
//  ArticleDetailCoordinator.swift
//  NEWSAPP
//
//  Created by RAM JI DUBEY on 23/10/25.
//

import UIKit
import Combine

final class PostDetailCoordinator: BaseCoordinator<Void> {
    private let navigationController: UINavigationController
    let post: Post
    init(navigationController: UINavigationController, post: Post) {
        self.post = post
        self.navigationController = navigationController
        super.init()
    }
    
    override func start() -> AnyPublisher<Void, Never> {
        let viewModel = PostDetailViewModel(post: post)
        let view = PostDetailView(viewModel: viewModel)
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
