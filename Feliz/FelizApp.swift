//
//  FelizApp.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/29.
//

import SwiftUI
import SwiftData

@main
struct FelizApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [HabitRule.self, DailyRecord.self, EarnedReward.self, PomodoroLog.self])
    }
}
