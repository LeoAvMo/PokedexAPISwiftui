//
//  EmptyState.swift
//  Appetizers
//
//  Created by Leo A.Molina on 14/07/25.
//

import SwiftUI

struct EmptyState: View {
    
    let imageName: String
    let message: String
    
    var body: some View {
        ZStack{
            Color(.systemBackground)
                .ignoresSafeArea(edges: .all)
            VStack{
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                
                Text(message)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding()
            }
            .offset(y: -45)
        }
        
    }
}

#Preview {
    EmptyState(imageName: "Pokeball", message: "No Pokémon in your Pokédex!")
}
