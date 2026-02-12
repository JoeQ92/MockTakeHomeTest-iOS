//
//  HomeViewModel.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import Foundation

protocol HomeViewModelType {

}

final class HomeViewModel: HomeViewModelType {
    let rickMortyService: RickMortyServiceType

    init(rickMortyService: RickMortyServiceType) {
        self.rickMortyService = rickMortyService
    }
}
