//
//  OrderView.swift
//  Appetizers
//
//  Created by Leo A.Molina on 26/06/25.
//

import SwiftUI

struct MyPokemonView: View {
    
    @EnvironmentObject var myPokemon: MyPokemon
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                VStack {
                    List{
                        ForEach(myPokemon.userPokemons, id: \.url){ pokemon in
                            
                            PokemonListCell(pokemon: pokemon, pokedexNumber: pokemon.pokedexNumber!)
                        }
                        .onDelete(perform: myPokemon.deletePokemon)
                        
                    }
                    .listStyle(InsetListStyle())
                    
                    Button {
                        print("Pokemon gotten!")
                    } label: {
                        Text("Register **\(myPokemon.totalPokemon) Pokémon**!")
                            .font(.title3)
                            .frame(width: 300, height: 50)
                            .foregroundStyle(.white)
                    }
                    .pokeGlassButtonStyle()
                    .padding(.bottom, 25)
                }
                
                if myPokemon.userPokemons.isEmpty {
                    EmptyState(imageName: "Pokeball", message: "You don't own any Pokémon yet!")
                }
            }
            .navigationTitle(Text("🎒 My Pokémon"))
        }
    }
    
        
}

#Preview {
    MyPokemonView().environmentObject(MyPokemon())
}
