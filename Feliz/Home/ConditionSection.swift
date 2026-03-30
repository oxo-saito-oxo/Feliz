//
//  ConditionSection.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/29.
//

import SwiftUI

struct ConditionSection: View {
    @Binding var selection: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("今日のコンディションは？")
                .font(.headline)
            
            Picker("コンディション", selection: $selection) {
                Text("絶好調").tag(5)
                Text("好調").tag(4)
                Text("普通").tag(3)
                Text("やや不調").tag(2)
                Text("絶不調").tag(1)
            }
            .pickerStyle(.menu)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white)
            .cornerRadius(12)
        }
    }
}
