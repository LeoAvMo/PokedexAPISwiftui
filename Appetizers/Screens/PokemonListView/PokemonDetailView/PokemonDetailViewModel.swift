//
//  PokemonDetailViewModel.swift
//  Appetizers
//
//  Created by Leo A.Molina on 06/07/25.
//

import SwiftUI
import Combine

final class PokemonDetailViewModel: ObservableObject {
    
    @Published var pokeDetail: PokemonDetail
    @Published var pokeSpecies: PokemonSpecies
    @Published var link: String = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/"
    @Published var alertItem: AlertItem?
    @Published var isLoading: Bool = false
    
    
    
    
    init() {
        self.pokeDetail = PokemonDetail(name: "", height: 0, weight: 0, types: [])
        self.pokeSpecies = PokemonSpecies(flavor_text_entries: [])
    }
    
    func getPokemon(dexNumber: Int) {
        
        isLoading = true
        
        NetworkManager.shared.getPokemonTypes(pokedexNumber: dexNumber) { result in
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                    case .success(let pokeDetail):
                        self.pokeDetail = pokeDetail
                    case .failure(let error):
                        switch error {
                        case .invalidURL:
                            self.alertItem = AlertContext.invalidURL
                            
                        case .invalidResponse:
                            self.alertItem = AlertContext.invalidResponse
                        
                        case .invalidData:
                            self.alertItem = AlertContext.invalidData
                        
                        case .unableToComplete:
                            self.alertItem = AlertContext.unableToComplete
                        }
                }
            }
        }
        
    }
    
    func getPokemonSpecies(dexNumber: Int) {
        
        isLoading = true
        
        NetworkManager.shared.getPokemonSpecies(pokedexNumber: dexNumber) { result in
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                    case .success(let pokeSpecies):
                        self.pokeSpecies = pokeSpecies
                    case .failure(let error):
                        switch error {
                        case .invalidURL:
                            self.alertItem = AlertContext.invalidURL
                            
                        case .invalidResponse:
                            self.alertItem = AlertContext.invalidResponse
                        
                        case .invalidData:
                            self.alertItem = AlertContext.invalidData
                        
                        case .unableToComplete:
                            self.alertItem = AlertContext.unableToComplete
                        }
                }
            }
        }
        
    }

    
}
