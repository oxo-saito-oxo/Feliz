//
//  TaskListView.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/02.
//

import SwiftUI
import SwiftData

struct TaskListView: View {
    @Binding var todaysTasks: [HabitTask]
    
    var body: some View {
        // タスクがある時だけ表示する
        if !todaysTasks.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                Text("やることリスト")
                    .font(.system(size: 16, weight: .bold))
                
                ForEach(todaysTasks.indices, id: \.self) { index in
                    Button(action: {
                        // チェック状態を反転させる
                        todaysTasks[index].isCompleted.toggle()
                    }) {
                        HStack {
                            Image(systemName: todaysTasks[index].isCompleted ? "checkmark.square" : "square")
                                .foregroundColor(todaysTasks[index].isCompleted ? Color.accentColor : .gray)
                            Text(todaysTasks[index].title)
                                .foregroundColor(todaysTasks[index].isCompleted ? .gray : Color.text)
                            Spacer()
                        }
                        .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain) // ボタン特有の青い色などを消す
                }
            }
            .padding(.horizontal)
        }
    }
}
