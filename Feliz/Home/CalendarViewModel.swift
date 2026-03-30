//
//  CalendarViewModel.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/30.
//

import Foundation

class CalendarViewModel: ObservableObject {
    @Published var currentMonth: Date = Date()
    @Published var savedLogs: [Date: DailyLog] = [:]
    
    private let calendar = Calendar.current
    
    var yearMonthString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        formatter.locale = Locale(identifier: "en_US")
        return formatter.string(from: currentMonth)
    }
    
    func changeMonth(by value: Int) {
        if let newMonth = calendar.date(byAdding: .month, value: value, to: currentMonth) {
            currentMonth = newMonth
        }
    }
    // カレンダーに表示するための日付配列を計算する
    var daysInMonth: [Date?] {
        // 指定された月の「1日」を取得
        guard let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: currentMonth)) else { return [] }
        
        // 1日の曜日を取得（日曜始まり:1 〜 土曜始まり:7）
        let firstWeekday = calendar.component(.weekday, from: monthStart)
        let offset = firstWeekday - 1 // 1日の前にある空白マスの数
        
        // その月が何日まであるか（28〜31）を取得
        guard let range = calendar.range(of: .day, in: .month, for: monthStart) else { return [] }
        
        var days: [Date?] = []
        
        // ① 1日が始まる前の空白を埋める（nilを入れる）
        for _ in 0..<offset {
            days.append(nil)
        }
        
        // ② 1日から月末まで、実際の日付データを追加していく
        for day in 0..<range.count {
            if let date = calendar.date(byAdding: .day, value: day, to: monthStart) {
                // 安全策：時間分秒を00:00:00にしてカレンダー用に最適化
                days.append(calendar.startOfDay(for: date))
            }
        }
        
        // ③ 最後の空白を埋めて長方形（7の倍数）にする
        while days.count % 7 != 0 { days.append(nil) }
        
        return days
    }
    
}
