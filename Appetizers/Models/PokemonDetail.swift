//
//  PokemonDetail.swift
//  Appetizers
//
//  Created by Leo A.Molina on 07/07/25.
//


struct PokemonDetail: Decodable {
    let name: String
    let height: Int
    let weight: Int
    let types: [PokemonType]
}