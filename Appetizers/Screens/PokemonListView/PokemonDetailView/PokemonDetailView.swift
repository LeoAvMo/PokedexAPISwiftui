//
//  PokemonDetailView.swift
//  Appetizers
//
//  Created by Leo A.Molina on 05/07/25.
//

import SwiftUI


struct PokemonDetailView: View {
    @StateObject var viewModel = PokemonDetailViewModel()
    @State var pokemon: Pokemon
    @State var pokedexNumber: Int
    @Binding var isShowingDetail: Bool
    
    @EnvironmentObject var myPokemon: MyPokemon
    
    var pokemonDescription: String {
        guard !viewModel.pokeSpecies.flavor_text_entries.isEmpty else { return "Unkown" }
        return viewModel.pokeSpecies.flavor_text_entries[0].flavor_text.replacingOccurrences(of: "\n", with: " ").replacingOccurrences(of: "\u{000C}", with: " ")
    }
    
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                
                // Image
                HStack{
                    Spacer()
                    asyncImageView(pokedexNumber: pokedexNumber, imageURL: viewModel.link, height: 200, width: 200)
                    Spacer()
                }
                // Type Capsules
                PokemonTypesCaspule(types: viewModel.pokeDetail.types)
                
                Divider()
                
                //Title and Pokédex Number
                PokemonTitle(pokemonName: pokemon.name, pokedexNumber: pokedexNumber)
                // Details
                HStack (spacing: 4){
                    detailsText(detailNumber: viewModel.pokeDetail.weight, unit: "Kilograms")
                    detailsText(detailNumber: viewModel.pokeDetail.height, unit: "Meters")
                }
                // Desription Text
                DescriptionText(pokemonDescription: pokemonDescription)
                
                Spacer()
                
                //Button
                HStack{
                    Spacer()
                    Button {
                        isShowingDetail = false
                        myPokemon.add(pokemon)
                    } label: {
                        //                        PokeButton(buttonText: "Catch \(pokemon.name.capitalized)!")
                        Text("Catch **\(pokemon.name.capitalized)**!")
                            .font(.title3)
                            .frame(width: 250, height: 50)
                            .foregroundStyle(.white)

                    }
                    .modifier(GlassButtonModifiers())
                    .padding(.bottom, 5)
                    Spacer()
                }
            }
            .padding()
        }
        .frame(width: 320, height: 525)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(radius: 40)
        .overlay(
            PokeDismissButton(isShowingDetail: $isShowingDetail),
            alignment: .topTrailing)
        
        .onAppear{
            viewModel.getPokemon(dexNumber: pokedexNumber)
            viewModel.getPokemonSpecies(dexNumber: pokedexNumber)
        }
        
    }
}

#Preview {
    PokemonDetailView(pokemon: Pokemon(name: "BULBASAUR",
                                       url: URL(string: "https://pokeapi.co/api/v2/pokemon/1/")!),
                      pokedexNumber: 1,
                      isShowingDetail: .constant(false))
}


struct PokemonTitle: View {
    var pokemonName: String
    var pokedexNumber: Int
    
    var body: some View {
        HStack{
            Text("\(pokemonName.capitalized)")
                .font(.title)
                .bold()
            Spacer()
            Text("#\(pokedexNumber)")
                .font(.title)
                .bold()
                .foregroundStyle(.red)
        }
    }
}

struct PokemonTypesCaspule: View {
    var types: [PokemonType]
    var body: some View {
        HStack(spacing: 4){
            ForEach(types) { pokemonType in
                PokemonTypeCapsule(type: Types(rawValue: pokemonType.type.name) ?? .grass)
            }
            Spacer()
        }
    }
}

struct DescriptionText: View {
    var pokemonDescription: String
    var body: some View {
        Text("Description:")
            .font(.title2)
        Text(pokemonDescription)
            .font(.body)
    }
}
