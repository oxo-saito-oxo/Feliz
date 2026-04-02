import SwiftUI
import SwiftData

struct HomeView: View {
    @State private var selectedDate = Date()
    @State private var selectedCondition: Int? = nil
    @State private var maxAllowedCondition: Int? = nil
    @State private var todaysTasks: [HabitTask] = []
    @State private var isGoalAchieved: Bool = false
    @State private var diaryText: String = ""
    @State private var showingDiarySheet = false
    
    @Query private var allRules: [HabitRule]
    @Query private var allRecords: [DailyRecord]
    @Query private var allPomodoroLogs: [PomodoroLog]
    
    @AppStorage("todayCondition") private var todayCondition: Int = 5
    
    var selectedRecord: DailyRecord? {
        let calendar = Calendar.current
        return allRecords.first { calendar.isDate($0.date, inSameDayAs: selectedDate) }
    }
    
    var isFutureDate: Bool {
        Calendar.current.startOfDay(for: selectedDate) > Calendar.current.startOfDay(for: Date())
    }
    
    var pomodoroStats: (sets: Int, totalMinutes: Int) {
        let logsForDate = allPomodoroLogs.filter { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }
        let totalMinutes = logsForDate.reduce(0) { $0 + $1.durationMinutes }
        return (sets: logsForDate.count, totalMinutes: totalMinutes)
    }
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(spacing: 24) {
                    CustomCalendarView(selectedDate: $selectedDate)
                        .onChange(of: selectedDate) {
                            selectedCondition = nil
                            maxAllowedCondition = nil
                            todaysTasks = []
                            diaryText = ""
                            isGoalAchieved = false
                        }
                    
                    if let record = selectedRecord {
                        PastRecordCard(record: record, pomodoroSets: pomodoroStats.sets, pomodoroTotalMinutes: pomodoroStats.totalMinutes)
                    } else if isFutureDate {
                        FutureDateMessageView()
                    } else {
                        ConditionInputSection(
                            selectedDate: selectedDate,
                            selectedCondition: $selectedCondition,
                            maxAllowedCondition: $maxAllowedCondition,
                            todaysTasks: $todaysTasks,
                            todayCondition: $todayCondition,
                            allRules: allRules
                        )

                        TaskListView(todaysTasks: $todaysTasks)
                    }
                }
                .padding(.bottom, 80)
            }
            .background(Color.background.ignoresSafeArea())
            
            if selectedRecord == nil && !isFutureDate {
                FloatingRecordButton(showingDiarySheet: $showingDiarySheet)
            }
        }
        
        .sheet(isPresented: $showingDiarySheet) {
            DiarySheetView(
                isGoalAchieved: $isGoalAchieved,
                diaryText: $diaryText,
                selectedCondition: selectedCondition,
                selectedDate: selectedDate,
                pomodoroSets: pomodoroStats.sets,
                pomodoroTotalMinutes: pomodoroStats.totalMinutes
            )
        }
    }
}
