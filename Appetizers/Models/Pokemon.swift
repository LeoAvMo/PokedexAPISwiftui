//
//  Pokemon.swift
//  Appetizers
//
//  Created by Leo A.Molina on 03/07/25.
//

import Foundation

struct Pokemon: Decodable {
    let name: String
    let url: URL
}

extension Pokemon {
    var pokedexNumber: Int? {
        Int(url.lastPathComponent.trimmingCharacters(in: CharacterSet(charactersIn: "/")))
    }
}

struct PokemonResponse: Decodable {
    let results: [Pokemon]
}

// MockData
struct PokeMockData {
    static let samplePokemon: Pokemon = Pokemon(name: "Bulbasaur", url: URL(string: "https://pokeapi.co/api/v2/pokemon/1/")!)

    static let samplePokemons: [Pokemon] = [samplePokemon, samplePokemon, samplePokemon, samplePokemon]
    
    static let piplup: Pokemon = Pokemon(name: "Piplup", url: URL(string: "https://pokeapi.co/api/v2/pokemon/393/")!)
    static let chimchar: Pokemon = Pokemon(name: "Chimchar", url: URL(string: "https://pokeapi.co/api/v2/pokemon/390/")!)
    static let turtwig: Pokemon = Pokemon(name: "Turtwig", url: URL(string: "https://pokeapi.co/api/v2/pokemon/387/")!)
    
    static let sinnohStarters: [Pokemon] = [turtwig, chimchar, piplup]
}
