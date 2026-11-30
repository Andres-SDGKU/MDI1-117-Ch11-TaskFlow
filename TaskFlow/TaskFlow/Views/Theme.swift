//
//  Theme.swift
//  TaskFlow
//
//  Created by Andres de la Cruz on 11/8/26.
//

import SwiftUI

/// Visual constants shared by every view. Changing them never affects the tests.
enum Theme {
    static let accent = Color.accentColor
    static let cornerRadius: CGFloat = 24

    /// Palette for the header card (indigo → violet → blue).
    static let meshColors: [Color] = [
        Color(red: 0.48, green: 0.38, blue: 1.00), Color(red: 0.42, green: 0.36, blue: 0.96), Color(red: 0.36, green: 0.50, blue: 1.00),
        Color(red: 0.40, green: 0.30, blue: 0.92), Color(red: 0.35, green: 0.34, blue: 0.84), Color(red: 0.30, green: 0.42, blue: 0.95),
        Color(red: 0.30, green: 0.20, blue: 0.76), Color(red: 0.27, green: 0.24, blue: 0.72), Color(red: 0.22, green: 0.30, blue: 0.82)
    ]
}

/// Static 3×3 mesh gradient. It never animates, so UI tests never wait on it.
struct MeshBackground: View {
    let colors: [Color]

    var body: some View {
        MeshGradient(
            width: 3,
            height: 3,
            points: [
                .init(0, 0), .init(0.5, 0), .init(1, 0),
                .init(0, 0.5), .init(0.62, 0.42), .init(1, 0.5),
                .init(0, 1), .init(0.5, 1), .init(1, 1)
            ],
            colors: colors
        )
    }
}
