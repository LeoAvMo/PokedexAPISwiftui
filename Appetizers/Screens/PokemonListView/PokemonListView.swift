//
//  AppetizerListView.swift
//  Appetizers
//
//  Created by Leo A.Molina on 26/06/25.
//

import SwiftUI

struct PokemonListView: View {
    
    @StateObject var viewModel = PokemonListViewModel()
    @FocusState private var isSearchFieldFocused: Bool
    
    var body: some View {
        ZStack{
            NavigationStack{
                Picker("Region", selection: $viewModel.region) {
                    Text("Kanto").tag(PokemonRegion.kanto)
                    Text("Johto").tag(PokemonRegion.johto)
                    Text("Hoenn").tag(PokemonRegion.hoenn)
                    Text("Sinnoh").tag(PokemonRegion.sinnoh)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)
                
                List(viewModel.searchResults, id: \.url) { pokemon in
                    PokemonListCell(pokemon: pokemon, pokedexNumber: pokemon.pokedexNumber ?? 0)
//                      .listRowSeparator(.hidden)
//                      .listRowSeparatorTint(.accent)
                        .onTapGesture {
                            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                            viewModel.selectedPokemon = pokemon
                            viewModel.isShowingDetail = true
                            //Dismiss keyboard
                        }
                    
                }
                .listStyle(PlainListStyle())
                .navigationTitle("🔴 Pokémon")
                .disabled(viewModel.isShowingDetail)
            }
            .searchToolbarBehavior(.minimize)
            .task {
                viewModel.getPokemon(region: viewModel.region)
            }
            .blur(radius: viewModel.isShowingDetail ? 20 : 0)
            
            .onChange(of: viewModel.region) { _, newRegion in
                viewModel.getPokemon(region: newRegion)
            }
            .searchable(text: $viewModel.searchText)
            
            
            if viewModel.isShowingDetail {
                PokemonDetailView(pokemon: viewModel.selectedPokemon!, pokedexNumber: viewModel.selectedPokemon?.pokedexNumber ?? 0, isShowingDetail: $viewModel.isShowingDetail)
            }
            if viewModel.isLoading {
                LoadingView()
            }
            
        }
        .alert(item: $viewModel.alertItem) { alertItem in
            Alert(title: alertItem.title, message: alertItem.message, dismissButton: alertItem.dismissButton)
        }
    }
}

#Preview {
    PokemonListView()
}
