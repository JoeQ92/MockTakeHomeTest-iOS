//
//  HomeViewModelTests.swift
//  HomeViewModelTests
//
//  Created by Joe Quesne on 11/02/2026.
//

import Testing
@testable import MockTakeHome

struct HomeViewModelTests {
    
    @MainActor private let sut = HomeViewModel(coordinator: MockHomeCoordinator(), rickMortyService: MockRickMortyService())

    @Test @MainActor func testSelectFilter() async throws {
        #expect(sut.selectedFilter == .characters)

        sut.selectFilter(.episodes)
        #expect(sut.selectedFilter == .episodes)

        sut.selectFilter(.locations)
        #expect(sut.selectedFilter == .locations)

        sut.selectFilter(.characters)
        #expect(sut.selectedFilter == .characters)
    }

    @Test @MainActor func testFetchAllInitialPages() async throws {
        #expect(sut.characters.list.isEmpty)
        #expect(sut.locations.list.isEmpty)
        #expect(sut.episodes.list.isEmpty)
        await sut.fetchAllInitialPages()
        #expect(!sut.characters.list.isEmpty)
        #expect(!sut.locations.list.isEmpty)
        #expect(!sut.episodes.list.isEmpty)
    }

    @Test @MainActor func testFetchNextPage() async throws {
        await sut.fetchAllInitialPages()
        #expect(sut.characters.nextPage == 2)
        #expect(sut.locations.nextPage == 2)
        #expect(sut.episodes.nextPage == 2)

        sut.selectFilter(.characters)
        await sut.fetchNextPage()
        #expect(sut.characters.nextPage == nil)
        #expect(sut.characters.prevPage == 1)
    }

    @Test @MainActor func testFetchPreviousPage() async throws {
        await sut.fetchAllInitialPages()
        #expect(sut.characters.prevPage == nil)
        #expect(sut.locations.prevPage == nil)
        #expect(sut.episodes.prevPage == nil)

        sut.selectFilter(.characters)
        await sut.fetchNextPage()
        await sut.fetchPreviousPage()
        #expect(sut.characters.nextPage == 2)
        #expect(sut.characters.prevPage == nil)
    }
}
