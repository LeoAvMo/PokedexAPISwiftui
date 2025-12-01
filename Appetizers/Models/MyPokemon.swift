//
//  myPokemon.swift
//  Appetizers
//
//  Created by Leo A.Molina on 14/07/25.
//

import Foundation
import SwiftUI
import Combine

final class MyPokemon: ObservableObject {
    @Published var userPokemons: [Pokemon] = []
    
    var totalPokemon: Int {
        userPokemons.count
    }
    
    func add(_ pokemon: Pokemon) {
        userPokemons.append(pokemon)
    }
    
    func deletePokemon(at offsets: IndexSet){
        userPokemons.remove(atOffsets: offsets)
    }
}
