//
//  HabitTask.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/02.
//
import Foundation
import SwiftData

struct HabitTask: Identifiable {
    let id = UUID()
    let title: String
    var isCompleted: Bool = false
}

