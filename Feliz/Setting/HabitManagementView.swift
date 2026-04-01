//
//  HabitEditView.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/31.
//

import SwiftUI

struct HabitManagementView: View {
    @State private var selectedLevel: Int = 5
    
    var currentMaxLimit: Int {
        switch selectedLevel {
        case 5: return 10
        case 4: return 8
        case 3: return 6
        case 2: return 4
        case 1: return 2
        default:
            return 6
        }
    }
    @State private var mockData: [Int: [String]] = [
        5: ["腹筋 30回", "なわとび 1000回", "ふくらはぎストレッチ", "アプリ開発"],
        4: ["腹筋 25回", "なわとび 800回", "ふくらはぎストレッチ", "アプリ開発"],
        3: ["腹筋 20回", "なわとび 600回", "ふくらはぎストレッチ", "アプリ開発"],
        2: ["腹筋 15回", "なわとび 400回"],
        1: ["ふくらはぎストレッチ"]
    ]
    
    @State private var newTaskStr = ""
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 8) {
                Picker("コンディション", selection: $selectedLevel) {
                    Text("絶好調 5").tag(5)
                    Text("好調 4").tag(4)
                    Text("普通 3").tag(3)
                    Text("不調 2").tag(2)
                    Text("絶不調 1").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                let currentTasksCount = mockData[selectedLevel]? .count ?? 0
                
                HStack {
                    Text("登録タスク(\(currentTasksCount)/\(currentMaxLimit))")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(currentTasksCount >= currentMaxLimit ? .red: .gray)
                    
                    Spacer()
                    
                    if currentTasksCount >= currentMaxLimit {
                        Text("※これ以上の無理は禁物です！")
                            .font(.caption2)
                            .foregroundColor(.red)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
            }
            .padding(.vertical, 16)
            .background(Color.white)
            
            List {
                let currentHabits = mockData[selectedLevel] ?? []
                
                ForEach(currentHabits, id: \.self) { habit in
                    Text(habit)
                        .foregroundColor(.text)
                }
                .onDelete { indexSet in
                    mockData[selectedLevel]?.remove(atOffsets: indexSet)
                }
            }
            .scrollContentBackground(.hidden)
            
            HStack {
                TextField("新しい習慣を追加...", text: $newTaskStr)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.leading)
                
                let currentTasksCount = mockData[selectedLevel]?.count ?? 0
                
                Button(action: {
                    if !newTaskStr.isEmpty && currentTasksCount < currentMaxLimit {
                        if mockData[selectedLevel] == nil {
                            mockData[selectedLevel] = []
                        }
                        mockData[selectedLevel]?.append(newTaskStr)
                        newTaskStr = ""
                    }
                }) {
                    Text("追加")
                        .bold()
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.accentColor)
                        .cornerRadius(8)
                }
                .padding(.trailing)
                .disabled(newTaskStr.isEmpty || currentTasksCount >= currentMaxLimit)
                .opacity((newTaskStr.isEmpty || currentTasksCount >= currentMaxLimit) ? 0.5 : 1.0)
            }
            .padding(.bottom, 20)
            .padding(.top, 10)
            .background(Color.background)
        }
        .background(Color.background.ignoresSafeArea())
        .navigationTitle("コンディション別 タスク管理")
        .navigationBarTitleDisplayMode(.inline)
    }
}

