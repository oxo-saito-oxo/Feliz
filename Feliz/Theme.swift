//
//  Theme.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/29.
//

import SwiftUI

extension Color {
    static let background = Color(hex: "F1F1F2")
    static let subText = Color(hex: "3D3B3F")
    static let text = Color(hex: "1D1C1C")
    static let button = Color(hex: "A1D6B2")
    static let accent = Color(hex: "1995AD")
    
    static let condition5 = Color(hex: "F277B0")
    static let condition4 = Color(hex: "F2B3D6")
    static let condition3 = Color(hex: "EDF25E")
    static let condition2 = Color(hex: "30BFBF")
    static let condition1 = Color(hex: "2D61A6")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
        }
    }

extension Font {
    static let title = Font.system(size: 20, weight: .bold, design: .default)
    static let title2 = Font.system(size: 18, weight: .bold, design: .default)
    static let body = Font.system(size: 16, weight: .regular, design: .default)
}
