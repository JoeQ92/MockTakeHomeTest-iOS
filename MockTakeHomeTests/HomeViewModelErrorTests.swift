//
//  HomeViewModelErrorTests.swift
//  MockTakeHomeTests
//
//  Created by Joe Quesne on 19/02/2026.
//

import Testing
@testable import MockTakeHome

struct HomeViewModelErrorTests {

    @MainActor private let sut = HomeViewModel(coordinator: MockHomeCoordinator(), rickMortyService: MockRickMortyServiceError())

    @Test @MainActor func testFetchAllError() async throws {
        await sut.fetchAllInitialPages()
        #expect(sut.error == .fetchInitialPages)
    }

    @Test @MainActor func testFetchNextPageError() async throws {
        await sut.fetchNextPage()
        #expect(sut.error == .fetchNextPage)
    }

    @Test @MainActor func testFetchPreviousPageError() async throws {
        await sut.fetchPreviousPage()
        #expect(sut.error == .fetchPreviousPage)
    }

    @Test @MainActor func testClearError() async throws {
        #expect(sut.error == nil)
        await sut.fetchAllInitialPages()
        #expect(sut.error == .fetchInitialPages)
        sut.clearError()
        #expect(sut.error == nil)
    }
}
