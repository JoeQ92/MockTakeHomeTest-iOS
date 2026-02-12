//
//  HomeCoordinator.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import UIKit

final class HomeCoordinator: Coordinator {
    var navigationController: UINavigationController
    let rickMortyService: RickMortyServiceType

    var childCoordinators: [Coordinator] = []

    init(navigationController: UINavigationController, rickMortyService: RickMortyServiceType = RickMortyService()) {
        self.navigationController = navigationController
        self.rickMortyService = rickMortyService
    }

    func start() {
        let viewModel = HomeViewModel(rickMortyService: rickMortyService)
        let viewController = HomeViewController(viewModel: viewModel)
        navigationController.pushViewController(viewController, animated: false)
    }
}
