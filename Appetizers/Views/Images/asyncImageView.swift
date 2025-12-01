//
//  asyncImageView.swift
//  Appetizers
//
//  Created by Leo A.Molina on 07/07/25.
//

import SwiftUI

struct asyncImageView: View {
    @State public var pokedexNumber: Int
    @State public var imageURL: String
    @State public var height: CGFloat
    @State public var width: CGFloat
    
    var body: some View {
        AsyncImage(url: URL(string: "\(imageURL)\(pokedexNumber).png")) { image in
            image
                .resizable()
                .scaledToFill()
                .padding()
                .shadow(color: Color("accent"), radius: 25)
        } placeholder: {
            Image("Pokeball")
                .resizable()
                .scaledToFit()
        }
        .frame(width: width, height: height)
    }
}
