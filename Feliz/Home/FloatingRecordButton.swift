//
//  FloatingRecordButton.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/02.
//

import SwiftUI
import SwiftData

struct FloatingRecordButton: View {
    @Binding var showingDiarySheet: Bool
    
    var body: some View {
        Button(action: {
            showingDiarySheet = true // シートを開く
        }) {
            Image(systemName: "moon.stars.fill")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
                .padding(18)
                .background(Color.accentColor)
                .clipShape(Circle())
                .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 5)
        }
        .padding(.trailing, 20)
        .padding(.bottom, 20)
    }
}
