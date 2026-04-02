import SwiftUI
import SwiftData

struct RewardGalleryView: View {
    @State private var showingAddRewardSheet = false
    @Query(sort: \EarnedReward.date, order: .reverse) private var allRewards: [EarnedReward]
    
    var body: some View {
        ScrollView {
            if allRewards.isEmpty {
                VStack(spacing: 20) {
                    Image(systemName: "gift.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.gray.opacity(0.3))
                    Text("まだゲットしたご褒美はありません。\nスタンプを貯めてショップで交換しよう！")
                        .bold()
                        .multilineTextAlignment(.center)
                        .foregroundColor(.gray)
                }
                .padding(.top, 100)
            } else {
                VStack(spacing: 24) {
                    ForEach(allRewards) { reward in
                        VStack(alignment: .leading, spacing: 0) {
                            
                            // ============================================
                            // ▼ ここが写真（画像）の描画部分！！！
                            // ============================================
                            ZStack {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.15))
                                    .frame(height: 180)
                                
                                // 写真があれば、いっぱいに広げて表示！
                                if let data = reward.imageData, let uiImage = UIImage(data: data) {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 180) // 枠にピタッと収める
                                        .clipped()          // はみ出た部分を切り落とす
                                } else {
                                    // 万が一写真が無い（登録しなかった）場合はアイコンを出す
                                    Image(systemName: reward.placeholderIcon)
                                        .font(.system(size: 60))
                                        .foregroundColor(reward.themeColor.opacity(0.5))
                                }
                                
                                VStack {
                                    HStack {
                                        Spacer()
                                        Text("カード \(reward.cost)枚")
                                            .font(.caption)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(reward.themeColor)
                                            .cornerRadius(20)
                                            .padding(12)
                                    }
                                    Spacer()
                                }
                            }
                            
                            // 文字情報エリア
                            HStack {
                                Text(reward.title)
                                    .font(.headline)
                                    .foregroundColor(.text)
                                Spacer()
                                Text(reward.date.formatted(date: .numeric, time: .omitted))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                        }
                        .cornerRadius(20)
                        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
                    }
                }
                .padding(20)
            }
        }
        .frame(maxWidth: .infinity)
        .background(Color.background.ignoresSafeArea())
        .navigationTitle("✨ ご褒美録")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingAddRewardSheet = true }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(.accentColor)
                }
            }
        }
        .sheet(isPresented: $showingAddRewardSheet) {
            CardShopView()
                .presentationDetents([.large, .medium])
        }
    }
}

extension EarnedReward {
    var placeholderIcon: String {
        switch cost {
        case 1:  return "cup.and.saucer.fill"
        case 3:  return "book.closed.fill"
        case 18: return "crown.fill"
        default: return "gift.fill"
        }
    }
    var themeColor: Color {
        switch cost {
        case 1:  return .button
        case 3:  return .accentColor
        case 18: return .condition5
        default: return .gray
        }
    }
}

