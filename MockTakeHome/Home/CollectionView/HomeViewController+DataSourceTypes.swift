//
//  HomeViewController+Types.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import UIKit

extension HomeViewController {
    typealias DiffableDataSource = UICollectionViewDiffableDataSource<Section, Item>

    nonisolated enum Section: Hashable, Sendable {
        case characters

        var title: String {
            switch self {
            case .characters:
                return "Characters"
            }
        }
    }

    nonisolated enum Item: Hashable, Sendable {
        case character(Character)
    }
}
