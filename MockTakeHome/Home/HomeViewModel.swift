//
//  HomeViewModel.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import Foundation

protocol HomeViewModelType {
    func fetchAllInitialPages()
    func selectFilter(_ section: HomeSection)
    func fetchNextPage()
    func fetchPreviousPage()
    func selectItem(_ item: HomeCellItemType)

    var characters: PageData<Character> { get }
    var locations: PageData<Location> { get }
    var episodes: PageData<Episode> { get }
    var selectedFilter: HomeSection { get }
}

struct PageData<T: HomeCellItemType> {
    var list: [T] = []
    var prevPage: Int?
    var nextPage: Int?
}

@MainActor
@Observable
final class HomeViewModel: HomeViewModelType {
    let coordinator: HomeCoordinatorType
    let rickMortyService: RickMortyServiceType
    var characters = PageData<Character>()
    var locations = PageData<Location>()
    var episodes = PageData<Episode>()
    var selectedFilter: HomeSection = .characters

    init(coordinator: HomeCoordinatorType, rickMortyService: RickMortyServiceType) {
        self.coordinator = coordinator
        self.rickMortyService = rickMortyService
    }

    func fetchAllInitialPages() {
        Task {
            do {
                async let chars = PageData(list: fetchCharacters(page: 1).results, prevPage: nil, nextPage: 2)
                async let locs = PageData(list: fetchLocations(page: 1).results, prevPage: nil, nextPage: 2)
                async let eps = PageData(list: fetchEpisodes(page: 1).results, prevPage: nil, nextPage: 2)

                (self.characters, self.locations, self.episodes) = try await (chars, locs, eps)
            }
        }
    }

    func fetchNextPage() {
        fetch(section: selectedFilter, page: getPages(for: selectedFilter).nextPage)
    }

    func fetchPreviousPage() {
        fetch(section: selectedFilter, page: getPages(for: selectedFilter).prevPage)
    }

    func selectFilter(_ section: HomeSection) {
        selectedFilter = section
    }

    func selectItem(_ item: HomeCellItemType) {
        coordinator.showDetail(item: item)
    }
}

private extension HomeViewModel {
    func fetchCharacters(page: Int) async throws -> CharacterResponse {
        return try await rickMortyService.fetchCharacters(page: page)
    }

    func fetchLocations(page: Int) async throws -> LocationResponse {
        return try await rickMortyService.fetchLocations(page: page)
    }

    func fetchEpisodes(page: Int) async throws -> EpisodeResponse {
        return try await rickMortyService.fetchEpisodes(page: page)
    }

    func fetch(section: HomeSection, page: Int?) {
        guard let page else { return }

        Task {
            do {
                switch section {
                case .characters:
                    let response = try await fetchCharacters(page: page)
                    characters = PageData(list: response.results, prevPage: response.info.prevInt, nextPage: response.info.nextInt)
                case .locations:
                    let response = try await fetchLocations(page: page)
                    locations = PageData(list: response.results, prevPage: response.info.prevInt, nextPage: response.info.nextInt)
                case .episodes:
                    let response = try await fetchEpisodes(page: page)
                    episodes = PageData(list: response.results, prevPage: response.info.prevInt, nextPage: response.info.nextInt)
                }
            }
        }
    }

    func getPages(for section: HomeSection) -> (prevPage: Int?, nextPage: Int?) {
        switch section {
        case .characters: return (characters.prevPage, characters.nextPage)
        case .locations: return (locations.prevPage, locations.nextPage)
        case .episodes: return (episodes.prevPage, episodes.nextPage)
        }
    }
}
