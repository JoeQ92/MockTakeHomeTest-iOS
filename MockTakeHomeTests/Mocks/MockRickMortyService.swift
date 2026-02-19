//
//  MockRickMortyService.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

@testable import MockTakeHome

struct MockRickMortyService: RickMortyServiceType {
    enum MockError: Error {
        case pageNotFound
    }

    func fetchCharacters(page: Int) async throws -> MockTakeHome.CharacterResponse {
        if page == 1 { return CharacterResponse.mockPage1 }
        else if page == 2 { return CharacterResponse.mockPage2 }
        else { throw MockError.pageNotFound }
    }

    func fetchLocations(page: Int) async throws -> MockTakeHome.LocationResponse {
        return LocationResponse.mock
    }

    func fetchEpisodes(page: Int) async throws -> MockTakeHome.EpisodeResponse {
        return EpisodeResponse.mock
    }
}
