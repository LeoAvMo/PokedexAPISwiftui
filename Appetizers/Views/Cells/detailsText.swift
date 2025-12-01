//
//  detailsText.swift
//  Appetizers
//
//  Created by Leo A.Molina on 07/07/25.
//

import SwiftUI

struct detailsText: View {
    var detailNumber: Int
    var unit: String
    var body: some View {
        Text("\(Float(detailNumber) * 0.1, specifier: "%.1f") \(unit)")
            .font(.caption)
            .frame(height: 12)
            .padding(4)
            .background(RoundedRectangle(cornerRadius: 8).fill(Color("brandSecondary")))
    }
}
