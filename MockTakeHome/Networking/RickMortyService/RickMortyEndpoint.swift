//
//  RickMortyEndpoint.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

enum RickMortyEndpoint: Endpoint {

    case allCharacters
    case allLocations
    case allEpisodes

    var method: HTTPMethod {
        return .get
    }

    var scheme: String {
        return "https"
    }

    var host: String {
        return "rickandmortyapi.com"
    }

    var path: String {
        switch self {
        case .allCharacters: return "/api/character"
        case .allLocations: return "/api/location"
        case .allEpisodes: return "/api/episode"
        }
    }

    var headers: [Header]? {
        nil
    }

    var queryItems: [URLQueryItem]? {
        nil
    }

    var body: (any Encodable)? {
        nil
    }
}
