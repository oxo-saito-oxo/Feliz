//
//  PompdoroLog.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/01.
//
import Foundation
import SwiftData

@Model
class PomodoroLog {
    var id: UUID = UUID()
    var date: Date          
    var durationMinutes: Int
    
    init(date: Date = Date(), durationMinutes: Int) {
        self.date = date
        self.durationMinutes = durationMinutes
    }
}
