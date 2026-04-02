//
//  PastRecordCard.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/02.
//

import SwiftUI
import SwiftData

struct PastRecordCard: View {
    let record: DailyRecord
    let pomodoroSets: Int
    let pomodoroTotalMinutes: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Text(record.date, style: .date)
                    .font(.headline)
                    .foregroundColor(.gray)
                Spacer()
                Text(record.isGoalAchieved ? "💮 目標達成！" : "💭 惜しい！")
                    .font(.subheadline)
                    .bold()
                    .foregroundColor(record.isGoalAchieved ? .accentColor : .gray)
            }
            
            HStack(spacing: 12) {
                Text("この日のコンディション:")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Circle()
                    .fill(record.calendarCellColor)
                    .frame(width: 20, height: 20)
                
                Text("レベル \(record.condition)")
                    .font(.headline)
                    .foregroundColor(record.calendarCellColor)
            }
            
            if !record.diaryText.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("🌙 振り返り・日記")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Text(record.diaryText)
                        .font(.body)
                        .foregroundColor(.text)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                }
            }
            
            if pomodoroSets > 0 {
                VStack(alignment: .leading, spacing: 8) {
                    Text("ポモドーロ記録")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    let hours = pomodoroTotalMinutes / 60
                    let minutes = pomodoroTotalMinutes % 60
                    let timeString = hours > 0 ? "\(hours)時間\(minutes)分" : "\(minutes)分"
                    
                    Text("\(pomodoroSets)セット（合計: \(timeString)）")
                        .font(.body)
                        .foregroundColor(.text)
                }
            } else {
                Text("※ この日のポモドーロ記録はありません")
                    .font(.caption2)
                    .foregroundColor(.gray.opacity(0.5))
            }
        }
        .padding(24)
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}
