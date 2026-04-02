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
    
    var daysInMonth: [Date?] {
        guard let monthStart = calendar.date(from: calendar.dateComponents([.year, .month], from: currentMonth)) else { return [] }
        
        let firstWeekday = calendar.component(.weekday, from: monthStart)
        let offset = firstWeekday - 1
        
        guard let range = calendar.range(of: .day, in: .month, for: monthStart) else { return [] }
        
        var days: [Date?] = []
        
        for _ in 0..<offset {
            days.append(nil)
        }
        
        for day in 0..<range.count {
            if let date = calendar.date(byAdding: .day, value: day, to: monthStart) {
                days.append(calendar.startOfDay(for: date))
            }
        }
        
        while days.count % 7 != 0 { days.append(nil) }
        
        return days
    }
    
}
