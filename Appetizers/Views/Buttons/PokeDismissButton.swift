//
//  PokeDismissButton.swift
//  Appetizers
//
//  Created by Leo A.Molina on 09/07/25.
//

import SwiftUI

struct PokeDismissButton: View {
    @Binding var isShowingDetail: Bool
    var body: some View {
        Button{
            isShowingDetail = false
        } label: {
            Image(systemName: "xmark")
                .foregroundStyle(.accent)
                .frame(width: 20, height: 30)
        }
        .buttonStyle(.glass)
        .padding()
    }
}

#Preview {
    PokeDismissButton(isShowingDetail: .constant(true))
}
