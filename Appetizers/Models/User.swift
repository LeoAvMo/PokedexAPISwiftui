//
//  User.swift
//  Appetizers
//
//  Created by Leo A.Molina on 12/07/25.
//

import Foundation

struct User: Codable {
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var birthday: Date = Date()
    var shinyPokemon: Bool = false
    var threeDimensionalSprites: Bool = false
}
