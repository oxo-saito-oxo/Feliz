//
//  DailyLog.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/30.
//

import SwiftUI

struct DailyLog : Identifiable {
    let id: Date
    let date: Date
    let condition: Int?
    let isGoalAchieved: Bool
    
    var calendarCellColor: Color {
        guard let condition = condition else { return .clear }
        
        let baseColor: Color = {
            switch condition {
            case 5: return  .condition5
            case 4: return  .condition4
            case 3: return  .condition3
            case 2: return  .condition2
            case 1: return  .condition1
            default: return .clear
            }
        }()
        
        if isGoalAchieved {
            return baseColor
        } else {
            return baseColor.opacity(0.3)
        }
        }
    }
