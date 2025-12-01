//
//  PokemonTypeCapsule.swift
//  Appetizers
//
//  Created by Leo A.Molina on 05/07/25.
//

import SwiftUI

struct PokemonTypeCapsule: View {
    @State public var type: Types
    var body: some View {
        ZStack{
            HStack(spacing: 3){
                Image(systemName: "\(type.capsulaImageName())")
                Text("\(type.rawValue.uppercased())")
                .bold()
                    
            }
            .font(.system(size: 10))
            .frame(height: 12)
            .foregroundStyle(.white)
            .padding(7)
            
            .background(RoundedRectangle(cornerRadius: 10).fill(type.capsuleColor()))
            
        }
        
    }
}

#Preview {
    PokemonTypeCapsule(type: Types.ground)
}
