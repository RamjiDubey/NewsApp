//
//  BaseCoordinator.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 15/09/25.
//

import Combine
import Foundation

class BaseCoordinator<ResultType> {
    
    typealias CoordinationResult = ResultType
    var subscribers = Set<AnyCancellable>()
    private let identifier = UUID()
    private var childCoordinators = [UUID: Any]()
    
    private func store<T>(coordinator: BaseCoordinator<T>) {
        childCoordinators[coordinator.identifier] = coordinator
    }
    
    private func free<T>(coordinator: BaseCoordinator<T>) {
        childCoordinators[coordinator.identifier] = nil
    }
    
    func coordinate<T>(to coordinator: BaseCoordinator<T>) -> AnyPublisher<T, Never> {
        store(coordinator: coordinator)
        return coordinator.start()
            .receive(on: DispatchQueue.main)
            .prefix(1)
            .handleEvents(receiveOutput: { [weak self] _ in
                self?.free(coordinator: coordinator)
            })
            .eraseToAnyPublisher()
    }
    
    @discardableResult
    func start() -> AnyPublisher<ResultType, Never> {
        fatalError("Start method should be implemented.")
    }
}
