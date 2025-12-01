//
//  ContentView.swift
//  Appetizers
//
//  Created by Leo A.Molina on 25/06/25.
//

import SwiftUI

struct PokemonTabView: View {
    
    @EnvironmentObject var myPokemon: MyPokemon
    
    var body: some View {
        TabView {
            
            Tab("Pokémon", systemImage: "dog.circle", role: .search){
                PokemonListView()
            }
            
            Tab("Profile", systemImage: "person"){
                AccountView()
            }
            
            Tab("My Pokémon", systemImage: "text.book.closed"){
                MyPokemonView()
            }
            .badge(myPokemon.totalPokemon)
        }
    }
}
 
#Preview {
    PokemonTabView().environmentObject(MyPokemon())
}
