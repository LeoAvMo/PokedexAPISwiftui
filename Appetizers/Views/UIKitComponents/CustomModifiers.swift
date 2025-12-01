//
//  CustomModifiers.swift
//  Appetizers
//
//  Created by Leo A.Molina on 14/07/25.
//

import SwiftUI

struct GlassButtonModifiers: ViewModifier {
    func body(content: Content) -> some View {
        content
            .glassEffect(.regular.tint(.accent.opacity(0.9)).interactive())
    }
}
