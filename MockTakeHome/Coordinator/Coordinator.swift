//
//  Coordinator.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import UIKit

protocol Coordinator: AnyObject {
    var childCoordinators: [Coordinator] { get set }
    var navigationController: UINavigationController { get set }

    func start()
}

extension Coordinator {
    func childDidFinish<T: Coordinator>(_ type: T.Type) {
        guard let index = childCoordinators.firstIndex(where: { $0 is T }) else {
            return
        }
        childCoordinators.remove(at: index)
    }

    func removeAllChildrenExcept<T: Coordinator>(_ type: T.Type) {
        childCoordinators = childCoordinators.filter { coordinator in
            if coordinator is T {
                return true
            } else {
                return false
            }
        }
    }
}
