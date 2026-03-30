//
//  SaveButton.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/29.
//

import SwiftUI

struct SaveButton: View {
    var body: some View {
        Button(action: {
           print("Saved!")
        }) {
            Text("保存")
                .font(.headline)
                .foregroundColor(.text)
                .frame(maxWidth: 150)
                .padding()
                .background(Color.button)
                .cornerRadius(12)
        }
        .padding(.top, 20)
    }
}
