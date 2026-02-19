//
//  MockHomeCoordinator.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

@testable import MockTakeHome

struct MockHomeCoordinator: HomeCoordinatorType {
    func showDetail(item: any MockTakeHome.HomeCellItemType) {}
}
