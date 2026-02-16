//
//  Location.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import Foundation

nonisolated struct LocationResponse: Decodable, Hashable, Sendable {
    let info: PageInfo
    let results: [Location]
}

nonisolated struct PageInfo: Decodable, Hashable, Sendable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}

nonisolated struct Location: Decodable, Hashable, Sendable {
    let id: Int
    let name: String
    let type: String
    let dimension: String
    let residents: [String]
    let url: String
    let created: Date
}
