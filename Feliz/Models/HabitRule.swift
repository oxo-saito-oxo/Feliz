//
//  HabitRule.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/01.
//

import Foundation
import SwiftData

@Model
class HabitRule {
    var id: UUID = UUID()
    var conditionLevel: Int
    var title: String
    
    init(conditionLevel: Int, title: String) {
        self.conditionLevel = conditionLevel
        self.title = title
    }
}
