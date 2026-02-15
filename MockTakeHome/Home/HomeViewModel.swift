//
//  HomeViewModel.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import Foundation

protocol HomeViewModelType {
    func fetchAllCharacters() async
    var characters: [Character] { get }
}

@MainActor
@Observable
final class HomeViewModel: HomeViewModelType {

    let rickMortyService: RickMortyServiceType
    var characters: [Character] = []

    init(rickMortyService: RickMortyServiceType) {
        self.rickMortyService = rickMortyService
    }

    func fetchAllCharacters() async {
        do {
            characters = try await rickMortyService.fetchAllCharacters()
        } catch {
            //TODO: Handle errors
        }
    }
}
