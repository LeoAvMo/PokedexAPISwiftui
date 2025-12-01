//
//  PokemonDetail.swift
//  Appetizers
//
//  Created by Leo A.Molina on 07/07/25.
//

import Foundation

struct PokemonSpecies: Decodable {
    let flavor_text_entries: [FlavorText]
}

struct FlavorText: Decodable {
    let flavor_text: String
}
