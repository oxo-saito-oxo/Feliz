//
//  DailyRecord.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/01.
//

import Foundation
import SwiftData

@Model
class DailyRecord {
    var id: UUID = UUID()
    var date: Date
    var condition: Int
    var diaryText: String
    var isGoalAchieved: Bool
    
    init(date: Date, condition: Int, diaryText: String = "", isGoalAchieved: Bool = false) {
        self.date = date
        self.condition = condition
        self.diaryText = diaryText
        self.isGoalAchieved = isGoalAchieved
    }
}
