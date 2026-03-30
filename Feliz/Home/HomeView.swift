import SwiftUI

struct HomeView: View {
    // カレンダーで選択されている日付（初期値は今日）
    @State private var selectedDate = Date()
    
    var body: some View {
        ZStack {
            // 背景色を敷く
            Color.background
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    // 自作したカレンダーを表示
                    CustomCalendarView(selectedDate: $selectedDate)
                    
                    // 今日のコンディションタイトル
                    VStack(alignment: .leading, spacing: 10) {
                        Text("今日のコンディションは？")
                            .font(.headline)
                            .foregroundColor(.text)
                        
                        // ここに後で選択ボタンやドロップダウンを置く
                        Rectangle()
                            .fill(Color.white)
                            .frame(height: 50)
                            .cornerRadius(10)
                            .overlay(Text("選択パーツ（予定）").foregroundColor(.gray))
                    }
                    .padding(.horizontal)
                    
                    // 日記入力タイトル
                    VStack(alignment: .leading, spacing: 10) {
                        Text("日記を書く")
                            .font(.headline)
                            .foregroundColor(.text)
                        
                        // ここに後でTextEditorを置く
                        Rectangle()
                            .fill(Color.white)
                            .frame(height: 150)
                            .cornerRadius(10)
                            .overlay(Text("入力エリア（予定）").foregroundColor(.gray))
                    }
                    .padding(.horizontal)
                    
                    // 保存ボタン
                    Button(action: {
                        print("保存ボタンが押されました")
                    }) {
                        Text("保存")
                            .font(.bold(.headline)())
                            .foregroundColor(.text)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.button)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
        }
    }
}
