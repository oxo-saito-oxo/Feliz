import SwiftUI
import SwiftData

struct HabitManagementView: View {
    @State private var selectedLevel: Int = 5
    
    @Environment(\.modelContext) private var context
    
    @Query private var allRules: [HabitRule]
    
    var currentMaxLimit: Int {
        switch selectedLevel {
        case 5: return 10
        case 4: return  8
        case 3: return  6
        case 2: return  4
        case 1: return  2
        default: return 6
        }
    }
    
    @State private var newTaskStr = ""
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 8) {
                Picker("コンディション", selection: $selectedLevel) {
                    Text("絶好調 (5)").tag(5)
                    Text("好調 (4)").tag(4)
                    Text("普通 (3)").tag(3)
                    Text("不調 (2)").tag(2)
                    Text("限界 (1)").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                let currentHabits = allRules.filter { $0.conditionLevel == selectedLevel }
                let currentTasksCount = currentHabits.count
                
                HStack {
                    Text("登録タスク (\(currentTasksCount)/\(currentMaxLimit))")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(currentTasksCount >= currentMaxLimit ? .red : .gray)
                    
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
                let currentHabits = allRules.filter { $0.conditionLevel == selectedLevel }
                ForEach(currentHabits) { rule in
                    Text(rule.title)
                        .foregroundColor(.text)
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let ruleToDelete = currentHabits[index]
                        context.delete(ruleToDelete)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            
          
            HStack {
                TextField("新しい習慣を追加...", text: $newTaskStr)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.leading)
                
                let currentHabits = allRules.filter { $0.conditionLevel == selectedLevel }
                let currentTasksCount = currentHabits.count
                
                Button(action: {
                    if !newTaskStr.isEmpty && currentTasksCount < currentMaxLimit {
                        let newRule = HabitRule(conditionLevel: selectedLevel, title: newTaskStr)
                        
                        context.insert(newRule)
                        
                        try? context.save() 
                        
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

