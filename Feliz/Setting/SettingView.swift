import SwiftUI

struct SettingView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 40) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("タスクの管理")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 20)
                        
                        NavigationLink(destination: HabitManagementView()) {
                            settingRow(icon: "list.clipboard.fill", title: "コンディション別のタスク管理", color: .accentColor)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("通知とアラーム")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 20)
                        
                        NavigationLink(destination: ReminderSettingsView()) {
                            settingRow(icon: "bell.fill", title: "リマインダー", color: .button)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("アプリについて")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 20)
                        
                        HStack {
                            Text("バージョン")
                                .foregroundColor(.text)
                            
                            Spacer()
                            
                            Text("1.0.0")
                                .foregroundColor(.gray)
                        }
                        .padding(20)
                        .background(Color.white)
                        .cornerRadius(15)
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                        .padding(.horizontal, 20)
                    }
                    
                    Spacer()
                }
                .padding(.top, 40)
            }
            .background(Color.background.ignoresSafeArea())
            .navigationTitle("設定")
        }
    }
}

func settingRow(icon: String, title: String, color: Color) -> some View {
    HStack(spacing: 16) {
        ZStack {
            Rectangle()
                .fill(color)
                .frame(width: 40, height: 40)
                .cornerRadius(10)
            
            Image(systemName: icon)
                .foregroundColor(.white)
                .font(.headline)
        }
        
        Text(title)
            .font(.headline)
            .foregroundColor(.text)
        
        Spacer()
        
        Image(systemName: "chevron.right")
            .foregroundColor(.gray.opacity(0.4))
    }
    .padding(16)
    .background(Color.white)
    .cornerRadius(15)
    .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
    .padding(.horizontal, 20)
}

