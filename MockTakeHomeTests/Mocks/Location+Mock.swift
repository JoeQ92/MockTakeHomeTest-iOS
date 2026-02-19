//
//  Location+Mock.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

import Foundation
@testable import MockTakeHome

extension Location {
    static let mock1 = Location(
        id: 1,
        name: "Earth (C-137)",
        type: "Planet",
        dimension: "Dimension C-137",
        residents: ["https://rickandmortyapi.com/api/character/1"],
        url: "https://rickandmortyapi.com/api/location/1",
        created: Date()
    )

    static let mock2 = Location(
        id: 3,
        name: "Citadel of Ricks",
        type: "Space station",
        dimension: "Unknown",
        residents: ["https://rickandmortyapi.com/api/character/8"],
        url: "https://rickandmortyapi.com/api/location/3",
        created: Date()
    )
}
