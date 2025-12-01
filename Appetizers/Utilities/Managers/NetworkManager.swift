//
//  NetworkManager.swift
//  Appetizers
//
//  Created by Leo A.Molina on 03/07/25.
//

import Foundation

final class NetworkManager {
    
    static let shared = NetworkManager()
    
    
    static func divideByRegion(limit: Int, offset: Int) -> String {
        return "?limit=\(limit)&offset=\(offset)"
    }
    
    static let pokemonListBaseURL = "https://pokeapi.co/api/v2/pokemon/"
    private let pokemonDetailURL: String = "https://pokeapi.co/api/v2/pokemon/"
    private let pokemonSpeciesURL: String = "https://pokeapi.co/api/v2/pokemon-species/"
    private let kantoPokemonListURL = pokemonListBaseURL + NetworkManager.divideByRegion(limit: 151, offset: 0)
    private let johtoPokemonListURL = pokemonListBaseURL + NetworkManager.divideByRegion(limit: 100, offset: 151)
    private let hoennPokemonListURL = pokemonListBaseURL + NetworkManager.divideByRegion(limit: 135, offset: 251)
    private let sinnohPokemonListURL = pokemonListBaseURL + NetworkManager.divideByRegion(limit: 107, offset: 386)
    
    private init() {}
    
    func getPokemonTypes(pokedexNumber: Int, completed: @escaping (Result<PokemonDetail, PokeError>) -> Void) {
        
        let pokeDetailURL:String = "\(pokemonDetailURL)\(pokedexNumber)"
        //Check if url works
        guard let url = URL(string: pokeDetailURL) else {
            completed(.failure(.invalidURL))
            return
        }
        
        let task = URLSession.shared.dataTask(with: URLRequest(url: url)) { data, response, error in
            if let _ = error {
                completed(.failure(.unableToComplete))
                return
            }
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                completed(.failure(.invalidResponse))
                return
            }
            
            guard let data else {
                completed(.failure(.invalidData))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let decodedResponse = try decoder.decode(PokemonDetail.self, from: data)
                completed(.success(decodedResponse.self))
            } catch {
                completed(.failure(.invalidData))
            }
        }
        task.resume()
    }
    
    func getPokemonSpecies(pokedexNumber: Int, completed: @escaping (Result<PokemonSpecies, PokeError>) -> Void) {
        
        let pokeSpeciesURL:String = "\(pokemonSpeciesURL)\(pokedexNumber)"
        //Check if url works
        guard let url = URL(string: pokeSpeciesURL) else {
            completed(.failure(.invalidURL))
            return
        }
        
        let task = URLSession.shared.dataTask(with: URLRequest(url: url)) { data, response, error in
            if let _ = error {
                completed(.failure(.unableToComplete))
                return
            }
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                completed(.failure(.invalidResponse))
                return
            }
            
            guard let data else {
                completed(.failure(.invalidData))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let decodedResponse = try decoder.decode(PokemonSpecies.self, from: data)
                completed(.success(decodedResponse.self))
            } catch {
                completed(.failure(.invalidData))
            }
        }
        task.resume()
    }
    
    func getPokemonListByRegion(region: PokemonRegion) async throws -> [Pokemon] {
        
        var regionURL: String = kantoPokemonListURL
        
        switch region {
            case .kanto:
                regionURL = kantoPokemonListURL
            case .johto:
                regionURL = johtoPokemonListURL
            case .hoenn:
                regionURL = hoennPokemonListURL
            case .sinnoh:
                regionURL = sinnohPokemonListURL
        }
            
        guard let url = URL(string: regionURL) else {
            throw PokeError.invalidURL
        }
            
        let (data, _) = try await URLSession.shared.data(from: url) // (data, response)
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(PokemonResponse.self, from: data).results
//            let decodedResponse = try decoder.decode(PokemonResponse.self, from: data)
//            return decodedResponse.results
        } catch {
            throw PokeError.invalidData
        }

    }
    
//    func getPokemonListByRegion(region: PokemonRegion, completed: @escaping (Result<[Pokemon], PokeError>) -> Void) {
//        
//        var regionURL: String = kantoPokemonListURL
//        
//        switch region {
//            case .kanto:
//                regionURL = kantoPokemonListURL
//            case .johto:
//                regionURL = johtoPokemonListURL
//            case .hoenn:
//                regionURL = hoennPokemonListURL
//            case .sinnoh:
//                regionURL = sinnohPokemonListURL
//        }
//        
//        //Check if url works
//        guard let url = URL(string: regionURL) else {
//            completed(.failure(.invalidURL))
//            return
//        }
//        
//        let task = URLSession.shared.dataTask(with: URLRequest(url: url)) { data, response, error in
//            if let _ = error {
//                completed(.failure(.unableToComplete))
//                return
//            }
//            
//            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
//                completed(.failure(.invalidResponse))
//                return
//            }
//            
//            guard let data = data else {
//                completed(.failure(.invalidData))
//                return
//            }
//            
//            do {
//                let decoder = JSONDecoder()
//                let decodedResponse = try decoder.decode(PokemonResponse.self, from: data)
//                completed(.success(decodedResponse.results))
//            } catch {
//                completed(.failure(.invalidData))
//            }
//        }
//        task.resume()
//    }
    
    
}

