//
//  Header.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

enum Header {
    case tokenTrading212(String)

    var field: String {
        switch self {
        case .tokenTrading212:
            return "Authorization"
        }
    }

    var value: String {
        switch self {
        case let .tokenTrading212(key):
            return key
        }
    }
}
