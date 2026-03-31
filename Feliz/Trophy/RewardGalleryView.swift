import SwiftUI

// ご褒美データの設計図に「写真（画像）」の枠を追加しました！
struct RewardItem: Identifiable {
    let id = UUID()
    let title: String
    let date: String
    let cost: Int
    // 今回は仮で、アイコンか写真かどうかを見分ける変数です
    let placeholderIcon: String
    let color: Color
}

struct RewardGalleryView: View {
    // 右上の「＋」ボタンを押した時に開く入力画面のスイッチ
    @State private var showingAddRewardSheet = false
    
    let rewards: [RewardItem] = [
        RewardItem(title: "新しいランニングシューズ", date: "2025/12/25", cost: 180, placeholderIcon: "shoe.2.fill", color: .condition5),
        RewardItem(title: "欲しかった技術書", date: "2026/2/20", cost: 30, placeholderIcon: "book.closed.fill", color: .accentColor),
        RewardItem(title: "ちょっといいコーヒー", date: "2026/3/10", cost: 10, placeholderIcon: "cup.and.saucer.fill", color: .button)
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                // 配列をループして豪華なカードを作る
                ForEach(rewards) { reward in
                    VStack(alignment: .leading, spacing: 0) {
                        
                        // ------------------------------------
                        // 【上部】写真を入れる大きなエリア！！
                        // ------------------------------------
                        ZStack {
                            // 実装前なので、今は仮の「写真が入る予定のグレーの空間」を作ります
                            Rectangle()
                                .fill(Color.gray.opacity(0.15))
                                .frame(height: 180) // 写真の高さ
                            
                            // 写真がない時は仮のアイコンを表示しておく
                            Image(systemName: reward.placeholderIcon)
                                .font(.system(size: 60))
                                .foregroundColor(reward.color.opacity(0.5))
                            
                            // 右上に小さく「スタンプ〇〇個」のタグを重ねてオシャに！
                            VStack {
                                HStack {
                                    Spacer()
                                    Text("スタンプ \(reward.cost)個")
                                        .font(.caption)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                    // スタンプ色でタグを塗る
                                        .background(reward.color)
                                        .cornerRadius(20)
                                        .padding(12)
                                }
                                Spacer()
                            }
                        }
                        
                        // ------------------------------------
                        // 【下部】文字情報エリア
                        // ------------------------------------
                        HStack {
                            Text(reward.title)
                                .font(.headline)
                                .foregroundColor(.text)
                            Spacer()
                            Text(reward.date)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white) // 文字エリアは白抜け
                    }
                    // 全体を角丸のひとつのカードにまとめる魔法
                    .cornerRadius(20)
                    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                }
            }
            .padding(20)
        }
        .background(Color.background.ignoresSafeArea())
        .navigationTitle("✨ ご褒美録")
        
        // ▼ ここが右上の「＋」追加ボタンです！！
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    showingAddRewardSheet = true
                }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(.accentColor)
                }
            }
        }
        // ▼ ＋ボタンを押すと下から「登録画面（今は仮の空白）」が出ます
        .sheet(isPresented: $showingAddRewardSheet) {
            CardShopView()
                .presentationDetents([.large, .medium])
        }
    }
}

