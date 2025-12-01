//
//  CatchButton.swift
//  Appetizers
//
//  Created by Leo A.Molina on 09/07/25.
//

import SwiftUI


struct PokeButton: View {
    var buttonText: String
    var body: some View {
        Text("\(buttonText)")
            .font(.title3)
            .frame(width: 260, height: 40)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .background(.accent)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    PokeButton(buttonText: "PokeButton")
}
