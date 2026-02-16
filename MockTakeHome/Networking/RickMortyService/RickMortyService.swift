//
//  RickMortyService.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

protocol RickMortyServiceType {
    func fetchAllCharacters() async throws -> [Character]
    func fetchAllLocations() async throws -> [Location]
    func fetchAllEpisodes() async throws -> [Episode]
}

struct RickMortyService: RickMortyServiceType {

    private let downloader: any HTTPDataDownloader

    init(downloader: any HTTPDataDownloader = URLSession.shared) {
        self.downloader = downloader
    }

    func fetchAllCharacters() async throws -> [Character] {
        let endpoint = RickMortyEndpoint.allCharacters
        let data = try await downloader.httpData(from: endpoint.asURLRequest())
        let response = try JSONDecoder.default.decode(CharacterResponse.self, from: data)
        return response.results
    }

    func fetchAllLocations() async throws -> [Location] {
        let endpoint = RickMortyEndpoint.allLocations
        let data = try await downloader.httpData(from: endpoint.asURLRequest())
        let response = try JSONDecoder.default.decode(LocationResponse.self, from: data)
        return response.results
    }

    func fetchAllEpisodes() async throws -> [Episode] {
        let endpoint = RickMortyEndpoint.allEpisodes
        let data = try await downloader.httpData(from: endpoint.asURLRequest())
        let response = try JSONDecoder.default.decode(EpisodeResponse.self, from: data)
        return response.results
    }
}
