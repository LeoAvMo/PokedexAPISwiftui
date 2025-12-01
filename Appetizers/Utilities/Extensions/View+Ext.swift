//
//  View+Ext.swift
//  Appetizers
//
//  Created by Leo A.Molina on 14/07/25.
//

import SwiftUI

extension View {
    func pokeGlassButtonStyle() -> some View {
        self.modifier(GlassButtonModifiers())
    }
}
