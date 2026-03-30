//
//  ConditionButton.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/30.
//

import SwiftUI

struct ConditionButton: View {
    let level: Int
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text("\(level)")
                .font(.system(size: 18, weight: .bold))
                .frame(width: 45, height: 45)
                .background(isSelected ? getConditionColor(for: level) : Color.white)
                .foregroundColor(isSelected ? .white : .text)
                .clipShape(Circle())
                .shadow(color: .black.opacity(0.1), radius: 3)
        }
    }
}

func getConditionColor(for level: Int) -> Color {
    switch level {
    case 5: return .condition5
    case 4: return .condition4
    case 3: return .condition3
    case 2: return .condition2
    case 1: return .condition1
    default: return .gray
    }
}
