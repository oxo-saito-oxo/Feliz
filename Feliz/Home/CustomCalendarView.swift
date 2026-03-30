import SwiftUI

struct CustomCalendarView: View {
    @StateObject var viewModel = CalendarViewModel()
    @Binding var selectedDate: Date
    
    let daysOfWeek = ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"]
    // カレンダー全体の高さを固定する
    let calendarHeight: CGFloat = 350
    
    var body: some View {
        VStack(spacing: 0) {
            // ヘッダー：月移動ボタンと現在の年月表示（ここは既存のまま）
            HStack {
                Button(action: { viewModel.changeMonth(by: -1) }) {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .padding(.horizontal)
                }
                Spacer()
                
                Text(viewModel.yearMonthString)
                    .font(.headline)
                    .foregroundColor(.text) // パレット定義に合わせて修正
                
                Spacer()
                Button(action: { viewModel.changeMonth(by: 1) }) {
                    Image(systemName: "chevron.right")
                        .font(.title2)
                        .padding(.horizontal)
                }
            }
            .foregroundColor(.text)
            .padding(.bottom, 5)
            
            // --- 格子状のカレンダー本体（VStack内のセルの並べ方を修正） ---
            VStack(spacing: 0) {
                // 曜日ヘッダー
                HStack(spacing: 0) {
                    ForEach(daysOfWeek, id: \.self) { day in
                        Text(day)
                            .font(.system(size: 12, weight: .bold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                        // 枠線を少し薄く
                            .border(Color.gray.opacity(0.3), width: 0.5)
                    }
                }
                
                // 日付グリッドの計算（ここも既存のまま）
                let days = viewModel.daysInMonth
                let rows = stride(from: 0, to: days.count, by: 7).map {
                    Array(days[$0..<min($0 + 7, days.count)])
                }
                
                // 各行（1週間分）を描画
                ForEach(0..<rows.count, id: \.self) { rowIndex in
                    HStack(spacing: 0) {
                        let currentRow = rows[rowIndex]
                        
                        // ① 日付があるマス
                        ForEach(0..<currentRow.count, id: \.self) { columnIndex in
                            let date = currentRow[columnIndex]
                            
                            // CalendarCellの呼び出し
                            CalendarCell(
                                date: date,
                                isSelected: date != nil && Calendar.current.isDate(date!, inSameDayAs: selectedDate),
                                log: date != nil ? viewModel.savedLogs[date!] : nil
                            )
                            .onTapGesture {
                                if let date = date { selectedDate = date }
                            }
                        }
                        
                        // ② 日付がない空白マス（枠線だけを描画）
                        if currentRow.count < 7 {
                            ForEach(0..<(7 - currentRow.count), id: \.self) { _ in
                                Color.clear
                                    .frame(maxWidth: .infinity)
                                // 日付マスと同じ高さを固定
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
        // onAppearでダミーデータを読み込む（確認用）
        .onAppear {
            loadDummyData(for: viewModel)
        }
    }
}

struct CalendarCell: View {
    let date: Date?
    let isSelected: Bool
    let log: DailyLog?
    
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
                    Color.subText.opacity(0.2)
                } else {
                    log?.calendarCellColor ?? Color.clear
                }
                }
            )
        .border(Color.subText.opacity(0.3), width: 0.5)
            }
    }

// 確認用ダミーデータ投入（Sep 2025を再現）
func loadDummyData(for viewModel: CalendarViewModel) {
    let calendar = Calendar.current
    let components = DateComponents(year: 2025, month: 9)
    guard let monthStart = calendar.date(from: components) else { return }
    
    // 例: 9月10日にコンディション3(普通)、達成ありを設定
    if let date10 = calendar.date(byAdding: .day, value: 9, to: monthStart) {
        let normalizedDate10 = calendar.startOfDay(for: date10)
        viewModel.savedLogs[normalizedDate10] = DailyLog(id: normalizedDate10, date: normalizedDate10, condition: 3, isGoalAchieved: true)
    }
    // 例: 9月12日にコンディション1(絶不調)、達成なしを設定
    if let date12 = calendar.date(byAdding: .day, value: 11, to: monthStart) {
        let normalizedDate12 = calendar.startOfDay(for: date12)
        viewModel.savedLogs[normalizedDate12] = DailyLog(id: normalizedDate12, date: normalizedDate12, condition: 1, isGoalAchieved: false)
    }
}
