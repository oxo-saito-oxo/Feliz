//
//  ConditionInputSection.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/02.
//
import SwiftUI
import SwiftData

struct ConditionInputSection: View {
    let selectedDate: Date
    @Binding var selectedCondition: Int?
    @Binding var maxAllowedCondition: Int?
    @Binding var todaysTasks: [HabitTask]
    @Binding var todayCondition: Int
    let allRules: [HabitRule]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 今日か過去かでテキストを出し分け
            Text(Calendar.current.isDateInToday(selectedDate) ? "今日のコンディションは？" : "この日はまだ記録がありません✏️")
                .font(.system(size: 16, weight: .bold))
            
            HStack(spacing: 15) {
                ForEach(1...5, id: \.self) { level in
                    ConditionButton(
                        level: level,
                        isSelected: selectedCondition == level,
                        action: {
                            // ボタンを押した時の処理をここにまとめる
                            selectedCondition = level
                            maxAllowedCondition = level
                            todayCondition = level
                            // 選んだレベルに一致する習慣ルールをタスクリストに変換してセット
                            todaysTasks = allRules.filter { $0.conditionLevel == level }
                                .map { HabitTask(title: $0.title) }
                        }
                    )
                    // 選択制限がある場合の見た目の制御
                    .opacity((maxAllowedCondition != nil && level > maxAllowedCondition!) ? 0.3 : 1.0)
                    .disabled(maxAllowedCondition != nil && level > maxAllowedCondition!)
                }
            }
        }
        .padding(.horizontal)
    }
}
