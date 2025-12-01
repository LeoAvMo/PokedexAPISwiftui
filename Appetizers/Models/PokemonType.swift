//
//  PokemonType.swift
//  Appetizers
//
//  Created by Leo A.Molina on 05/07/25.
//

import SwiftUI

struct PokemonType: Decodable, Identifiable {
    let slot: Int
    let type: PokemonTypeDetail
    
    var id: Int { slot }
}

struct PokemonTypeDetail: Decodable {
    let name: String
    let url: String
}

enum Types: String, CaseIterable, Identifiable {
    case normal = "normal"
    case rock = "rock"
    case fire = "fire"
    case water = "water"
    case electric = "electric"
    case grass = "grass"
    case ice = "ice"
    case fighting = "fighting"
    case poison = "poison"
    case ground = "ground"
    case fairy = "fairy"
    case bug = "bug"
    case dark = "dark"
    case steel = "steel"
    case dragon = "dragon"
    case flying = "flying"
    case ghost = "ghost"
    case psychic = "psychic"
    
    var id: String { self.rawValue }
    
    func capsuleColor() -> Color {
        switch self {
            case .normal:
                return Color("normal")
            case .fire:
                return Color("fire")
            case .water:
                return Color("water")
            case .electric:
                return Color("electric")
            case .grass:
                return Color("grass")
            case .ice:
                return Color("ice")
            case .fighting:
                return Color("fighting")
            case .poison:
                return Color("poison")
            case .ground:
                return Color("ground")
            case .fairy:
                return Color("fairy")
            case .bug:
                return Color("bug")
            case .dark:
                return Color("dark")
            case .steel:
                return Color("steel")
            case .dragon:
                return Color("dragon")
            case .flying:
                return Color("flying")
            case .ghost:
                return Color("ghost")
            case .psychic:
                return Color("psychic")
            case .rock:
                return Color("rock")
        }
    }
    
    func capsulaImageName() -> String {
        switch self {
            case .normal:
                return "triangleshape.fill"
            case .fire:
                return "flame.fill"
            case .water:
                return "drop.fill"
            case .electric:
                return "bolt.fill"
            case .grass:
                return "leaf.fill"
            case .ice:
                return "snowflake"
            case .fighting:
                return "dumbbell.fill"
            case .poison:
                return "allergens.fill"
            case .ground:
                return "mountain.2.fill"
            case .fairy:
                return "sparkles"
            case .bug:
                return "ladybug.fill"
            case .dark:
                return "moon.stars.fill"
            case .steel:
                return "gearshape.fill"
            case .dragon:
                return "lizard.fill"
            case .flying:
                return "wind"
            case .ghost:
                return "heart.slash.fill"
            case .psychic:
                return "eye.fill"
            case .rock:
                return "fossil.shell.fill"
        }
    }
}
