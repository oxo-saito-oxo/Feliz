import SwiftUI
import SwiftData

struct CustomCalendarView: View {
    @StateObject var viewModel = CalendarViewModel()
    @Binding var selectedDate: Date
    @Query private var allRecords: [DailyRecord]
    
    let daysOfWeek = ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"]
    let calendarHeight: CGFloat = 350
    
    var recordsDict: [Date: DailyRecord] {
        var dict: [Date: DailyRecord] = [:]
        let calendar = Calendar.current
        for record in allRecords {
            let startOfDay = calendar.startOfDay(for: record.date)
            dict[startOfDay] = record
        }
        return dict
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { viewModel.changeMonth(by: -1) }) {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .padding(.horizontal)
                }
                Spacer()
                Text(viewModel.yearMonthString)
                    .font(.headline)
                    .foregroundColor(.text)
                Spacer()
                Button(action: { viewModel.changeMonth(by: 1) }) {
                    Image(systemName: "chevron.right")
                        .font(.title2)
                        .padding(.horizontal)
                }
            }
            .padding(.bottom, 5)
            
            VStack(spacing: 0) {
                HStack(spacing: 0) {
                    ForEach(daysOfWeek, id: \.self) { day in
                        Text(day)
                            .font(.system(size: 12, weight: .bold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .border(Color.gray.opacity(0.3), width: 0.5)
                    }
                }
                
                let days = viewModel.daysInMonth
                let rows = stride(from: 0, to: days.count, by: 7).map {
                    Array(days[$0..<min($0 + 7, days.count)])
                }
                
                ForEach(0..<rows.count, id: \.self) { rowIndex in
                    HStack(spacing: 0) {
                        let currentRow = rows[rowIndex]
                        
                        ForEach(0..<currentRow.count, id: \.self) { columnIndex in
                            let date = currentRow[columnIndex]
                            
                            CalendarCell(
                                date: date,
                                isSelected: date != nil && Calendar.current.isDate(date!, inSameDayAs: selectedDate),
                                record: date != nil ? recordsDict[date!] : nil
                            )
                            .onTapGesture {
                                if let date = date { selectedDate = date }
                            }
                        }
                        
                        if currentRow.count < 7 {
                            ForEach(0..<(7 - currentRow.count), id: \.self) { _ in
                                Color.clear
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 60)
                                    .border(Color.gray.opacity(0.15), width: 0.5)
                            }
                        }
                    }
                }
            }
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.text, lineWidth: 1)
            )
        }
        .padding()
    }
}

struct CalendarCell: View {
    let date: Date?
    let isSelected: Bool
    let record: DailyRecord?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let date = date {
                Text("\(Calendar.current.component(.day, from: date))")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.text)
                    .padding(6)
                Spacer()
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 55)
        .background(
            Group {
                if isSelected {
                    Color.gray.opacity(0.2)
                } else {
                    record?.calendarCellColor ?? Color.clear
                }
            }
        )
        .border(Color.gray.opacity(0.3), width: 0.5)
    }
}

extension DailyRecord {
    var calendarCellColor: Color {
        let baseColor: Color
        switch condition {
        case 5: baseColor = .condition5
        case 4: baseColor = .condition4
        case 3: baseColor = .condition3
        case 2: baseColor = .condition2
        case 1: baseColor = .condition1
        default: baseColor = .clear
        }
        
        return isGoalAchieved ? baseColor : baseColor.opacity(0.3)
    }
}
