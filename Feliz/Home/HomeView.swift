import SwiftUI

struct HomeView: View {
    @State private var selectedDate = Date()
    @State private var selectedCondition: Int? = nil
    @State private var maxAllowedCondition: Int? = nil
    @State private var todaysTasks: [HabitTask] = []
    
    @State private var isGoalAchieved: Bool = false
    @State private var diaryText: String = ""
    @State private var showingDiarySheet = false
    
    @StateObject var calendarVM = CalendarViewModel()
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(spacing: 24) {
                    CustomCalendarView(selectedDate: $selectedDate)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("今日のコンディションは？")
                            .font(.system(size: 16, weight: .bold))
                        
                        HStack(spacing: 15) {
                            ForEach(1...5, id: \.self) { level in
                                ConditionButton(
                                    level: level,
                                    isSelected: selectedCondition == level,
                                    action: {
                                        if let maxLevel = maxAllowedCondition {
                                            if level < maxLevel {
                                                selectedCondition = level
                                                maxAllowedCondition = level
                                                todaysTasks = getHabits(for: level)
                                            }
                                        } else {
                                            selectedCondition = level
                                            maxAllowedCondition = level
                                            todaysTasks = getHabits(for: level)
                                        }
                                    }
                                )
                                .opacity((maxAllowedCondition != nil && level > maxAllowedCondition!) ? 0.3 : 1.0)
                                .disabled(maxAllowedCondition != nil && level > maxAllowedCondition!)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    if !todaysTasks.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("やることリスト")
                                .font(.system(size: 16, weight: .bold))
                            
                            ForEach(todaysTasks.indices, id: \.self) { index in
                                Button(action: {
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
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.bottom, 80)
            }
            .background(Color.background.ignoresSafeArea())
            
            Button(action: {
                showingDiarySheet = true
            }) {
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                    .padding(18)
                    .background(Color.accentColor)
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 5)
            }
            .padding(.trailing, 20)
            .padding(.bottom, 20)
        }
        .sheet(isPresented: $showingDiarySheet) {
            DiarySheetView(
                isGoalAchieved: $isGoalAchieved,
                diaryText: $diaryText,
                selectedCondition: selectedCondition
            )
        }
    }
}

struct DiarySheetView: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var isGoalAchieved: Bool
    @Binding var diaryText: String
    var selectedCondition: Int?
    
    var body: some View {
        VStack(spacing: 24) {
            Capsule()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 10)
            
            Text("🌙 今日の振り返り")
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
            
            Spacer()
            
            Button(action: {
                print("【シートから保存】Condition: \(selectedCondition ?? 0), Goal: \(isGoalAchieved)")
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

struct HabitTask: Identifiable {
    let id = UUID()
    let title: String
    var isCompleted: Bool = false
}

func getHabits(for level: Int) -> [HabitTask] {
    switch level {
    case 5:
        return [
            HabitTask(title: "腹筋 30回"),
            HabitTask(title: "なわとび 1000回"),
            HabitTask(title: "ふくらはぎストレッチ"),
            HabitTask(title: "アプリ開発")
        ]
    case 4:
        return [
            HabitTask(title: "腹筋 25回"),
            HabitTask(title: "なわとび 800回"),
            HabitTask(title: "ふくらはぎストレッチ"),
            HabitTask(title: "アプリ開発")
        ]
    case 3:
        return [
            HabitTask(title: "腹筋 20回"),
            HabitTask(title: "なわとび 600回"),
            HabitTask(title: "ふくらはぎストレッチ"),
            HabitTask(title: "アプリ開発")
        ]
    case 2:
        return [
            HabitTask(title: "腹筋 15回"),
            HabitTask(title: "なわとび 400回"),
            HabitTask(title: "ふくらはぎストレッチ"),
            HabitTask(title: "アプリ開発")
        ]
    case 1:
        return [
            HabitTask(title: "なわとび 100回"),
            HabitTask(title: "ふくらはぎストレッチ")
        ]
    default:
        return []
    }
}

