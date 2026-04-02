//
//  DiarySheetView.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/02.
//

import SwiftUI
import SwiftData

struct DiarySheetView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var context
    
    @Binding var isGoalAchieved: Bool
    @Binding var diaryText: String
    var selectedCondition: Int?
    var selectedDate: Date
    var pomodoroSets: Int
    var pomodoroTotalMinutes: Int
    
    var body: some View {
        VStack(spacing: 24) {
            Capsule()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 10)
            
            Text("🌙 振り返り・記録を保存")
                .font(.title2)
                .bold()
            
            HStack {
                Text("目標達成できた？")
                    .font(.system(size: 16, weight: .bold))
                Spacer()
                Picker("Achieve", selection: $isGoalAchieved) {
                    Text("○").tag(true)
                    Text("×").tag(false)
                }
                .pickerStyle(.segmented)
                .frame(width: 100)
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 12) {
                Text("日記・メモ")
                    .font(.system(size: 16, weight: .bold))
                
                TextEditor(text: $diaryText)
                    .frame(height: 150)
                    .padding(8)
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    )
            }
            .padding(.horizontal)
            
            if pomodoroSets > 0 {
                VStack(alignment: .leading, spacing: 12) {
                    Text("ポモドーロ記録")
                        .font(.system(size: 16, weight: .bold))
                    
                    let hours = pomodoroTotalMinutes / 60
                    let minutes = pomodoroTotalMinutes % 60
                    let timeString = hours > 0 ? "\(hours)時間\(minutes)分" : "\(minutes)分"
                    
                    Text("\(pomodoroSets)セット（合計: \(timeString)）")
                        .foregroundColor(.text)
                }
                .padding(.horizontal)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            Spacer()
            
            Button(action: {
                if let condition = selectedCondition {
                    let newRecord = DailyRecord(
                        date: selectedDate,
                        condition: condition,
                        diaryText: diaryText,
                        isGoalAchieved: isGoalAchieved
                    )
                    context.insert(newRecord)
                    try? context.save()
                }
                dismiss()
            }) {
                Text("保存して寝る！")
                    .font(.headline)
                    .foregroundColor(.text)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.button)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .background(Color.background.ignoresSafeArea())
    }
}

