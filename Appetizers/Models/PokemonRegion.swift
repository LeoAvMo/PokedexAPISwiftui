//
//  PokemonRegion.swift
//  Appetizers
//
//  Created by Leo A.Molina on 07/07/25.
//


enum PokemonRegion: String, CaseIterable, Identifiable {
    case kanto
    case johto
    case hoenn
    case sinnoh
    
    var id: Self {self}
}