//
//  PokemonListViewModel.swift
//  Appetizers
//
//  Created by Leo A.Molina on 03/07/25.
//


import SwiftUI
import Combine

@MainActor final class PokemonListViewModel: ObservableObject {
    
    @Published var pokemons: [Pokemon] = []
    @Published var region: PokemonRegion = .kanto
    @Published var pokedexNumbers: [Int] = []
    @Published var alertItem: AlertItem?
    @Published var isLoading: Bool = false
    @Published var isShowingDetail: Bool = false
    @Published var selectedPokemon: Pokemon? = nil
    @Published var searchText = ""
    
    var searchResults: [Pokemon] {
        if searchText.isEmpty {
            return pokemons
        } else {
            return pokemons.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    func getPokemon(region: PokemonRegion) {
        isLoading = true
        Task {
            do {
                pokemons = try await NetworkManager.shared.getPokemonListByRegion(region: region)
                isLoading = false
            } catch {
                if let pokeError = error as? PokeError {
                    switch pokeError {
                    case .invalidURL:
                        alertItem = AlertContext.invalidURL
                    case .invalidResponse:
                        alertItem = AlertContext.invalidResponse
                    case .invalidData:
                        alertItem = AlertContext.invalidData
                    case .unableToComplete:
                        alertItem = AlertContext.unableToComplete
                    }
                } else {
                    alertItem = AlertContext.invalidResponse 
                }
                
                isLoading = false
            }
        }
    }
    
//    func getPokemon(region: PokemonRegion) {
//        
//        isLoading = true
//        
//        NetworkManager.shared.getPokemonListByRegion(region: region) { result in
//            DispatchQueue.main.async {
//                self.isLoading = false
//                switch result {
//                    case .success(let pokemons):
//                        self.pokemons = pokemons
//                    case .failure(let error):
//                        switch error {
//                            case .invalidURL:
//                                self.alertItem = AlertContext.invalidURL
//                                
//                            case .invalidResponse:
//                                self.alertItem = AlertContext.invalidResponse
//                                
//                            case .invalidData:
//                                self.alertItem = AlertContext.invalidData
//                                
//                            case .unableToComplete:
//                                self.alertItem = AlertContext.unableToComplete
//                        }
//                }
//            }
//        }
//    }
    
    
    func getPokedexNumbers(pokemons: [Pokemon]) {
        switch self.region {
            case .kanto:
                self.pokedexNumbers = Array(1...151)
            case .johto:
                self.pokedexNumbers = Array(152...251)
            case .hoenn:
                self.pokedexNumbers = Array(252...386)
            case .sinnoh:
                self.pokedexNumbers = Array(387...493)
        }
    }
}

