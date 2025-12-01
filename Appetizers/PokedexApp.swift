//
//  AppetizersApp.swift
//  Appetizers
//
//  Created by Leo A.Molina on 25/06/25.
//

import SwiftUI

@main
struct PokedexApp: App {
    
    var myPokemon = MyPokemon()
    
    var body: some Scene {
        WindowGroup {
            PokemonTabView().environmentObject(myPokemon)
        }
    }
}
