//
//  HomeViewModel.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import Foundation

protocol HomeViewModelType {
    func fetchEverything()
    func select(section: HomeSection)
    var characters: [Character] { get }
    var locations: [Location] { get }
    var episodes: [Episode] { get }
    var currentSelection: HomeSection { get }
}

@MainActor
@Observable
final class HomeViewModel: HomeViewModelType {
    let rickMortyService: RickMortyServiceType
    var characters: [Character] = []
    var locations: [Location] = []
    var episodes: [Episode] = []
    var currentSelection: HomeSection = .characters

    init(rickMortyService: RickMortyServiceType) {
        self.rickMortyService = rickMortyService
    }

    func fetchEverything() {
        Task {
            do {
                async let fetchedCharacters = fetchAllCharacters()
                async let fetchedLocations = fetchAllLocation()
                async let fetchedEpisodes = fetchAllEpisodes()

                (self.characters, self.locations, self.episodes) = try await (fetchedCharacters, fetchedLocations, fetchedEpisodes)
            }
        }
    }

    func select(section: HomeSection) {
        currentSelection = section
    }
}

private extension HomeViewModel {
    func fetchAllCharacters() async throws -> [Character] {
        return try await rickMortyService.fetchAllCharacters()
    }

    func fetchAllLocation() async throws -> [Location] {
        return try await rickMortyService.fetchAllLocations()
    }

    func fetchAllEpisodes() async throws -> [Episode] {
        return try await rickMortyService.fetchAllEpisodes()
    }
}
