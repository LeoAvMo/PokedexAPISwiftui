//
//  AppetizerListCell.swift
//  Appetizers
//
//  Created by Leo A.Molina on 03/07/25.
//

import SwiftUI

struct PokemonListCell: View {
    let pokemon: Pokemon
    let pokedexNumber: Int
    let link: String = "https://www.pkparaiso.com/imagenes/shuffle/sprites/"
    
    var body: some View {
        
        var completeLink: String {
            if pokedexNumber < 10 {
                return "\(link)00\(pokedexNumber).png"
            }
            if pokedexNumber >= 10 && pokedexNumber < 100 {
                return "\(link)0\(pokedexNumber).png"
            }
            if pokedexNumber >= 100 {
                return "\(link)\(pokedexNumber).png"
            }
            return "\(link)000.png"
        }
        
        HStack{
                
            AsyncImage(url: URL(string: completeLink)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .padding(-5)
            } placeholder: {
                Image("Pokeball")
                    .resizable()
                    .scaledToFit()
                    .padding()
            }
            .frame(width: 100, height: 100)
                
            
            VStack(alignment: .leading, spacing: 5){
                Text(pokemon.name.capitalized)
                    .font(.title2)
                    .fontWeight(.medium)
                Text("#\(pokedexNumber)")
                    .font(.title3)
                    .bold()
                    .foregroundStyle(.red)
            }
            .padding(.leading)
        }
    }
}

#Preview {
    PokemonListCell(pokemon: PokeMockData.samplePokemon, pokedexNumber: 1)
}
