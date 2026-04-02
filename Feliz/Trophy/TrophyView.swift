import SwiftUI
import SwiftData

struct TrophyView: View {
    
    @Query private var allRecords: [DailyRecord]
    @Query private var allRewards: [EarnedReward]
    
    var totalLifetimeStamps: Int {
        return allRecords.filter { $0.isGoalAchieved }.count
    }
    
    var totalSpentCards: Int {
        return allRewards.reduce(0) { sum, reward in sum + reward.cost }
    }
    
    var spendableStamps: Int {
        return totalLifetimeStamps - (totalSpentCards * 10)
    }
    
    var currentCardStamps: Int {
        return spendableStamps % 10
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 30) {
                    
                    Text("スタンプカード")
                        .font(.title)
                        .bold()
                        .padding(.top, 20)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 5)
                        
                        VStack(spacing: 24) {
                            HStack(spacing: 15) {
                                ForEach(1...5, id: \.self) { index in
                                    StampCircle(index: index, isStamped: currentCardStamps >= index)
                                }
                            }
                            HStack(spacing: 15) {
                                ForEach(6...10, id: \.self) { index in
                                    StampCircle(index: index, isStamped: currentCardStamps >= index)
                                }
                            }
                            
                            Divider()
                                .padding(.horizontal, 10)
                            
                        }
                        .padding(25)
                    }
                    .padding(.horizontal, 20)
                    
                    VStack(spacing: 24) {
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("💳 今使えるスタンプ（貯金）")
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundColor(.accentColor)
                                
                                Text("\(spendableStamps) 個")
                                    .font(.system(size: 32, weight: .black))
                                    .foregroundColor(.text)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("全体の累計（歴史）")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                
                                Text("\(totalLifetimeStamps) 個")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.bottom, 5)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("🥈 💳3枚（1,500円）のご褒美まで")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                Spacer()
                                Text("\(spendableStamps) / 30")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            ProgressView(value: Double(min(spendableStamps, 30)), total: 30)
                                .tint(Color.accentColor)
                                .scaleEffect(x: 1, y: 2, anchor: .center)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("🥇 💳18枚（10,000円）のご褒美まで")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                Spacer()
                                Text("\(spendableStamps) / 180")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            ProgressView(value: Double(min(spendableStamps, 180)), total: 180)
                                .tint(Color.condition5)
                                .scaleEffect(x: 1, y: 2, anchor: .center)
                        }
                    }
                    .padding(20)
                    .background(Color.white)
                    .cornerRadius(15)
                    .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 5)
                    .padding(.horizontal, 20)
                    
                    NavigationLink(destination: RewardGalleryView()) {
                        HStack(spacing: 12) {
                            Image(systemName: "gift.fill")
                                .foregroundColor(.accentColor)
                                .font(.title2)
                            
                            Text("これまでにゲットしたご褒美録")
                                .font(.headline)
                                .foregroundColor(.text)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.05), radius: 3)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    Spacer()
                }
                .padding(.bottom, 60)
            }
            .background(Color.background.ignoresSafeArea())
        }
    }
}

struct StampCircle: View {
    let index: Int
    let isStamped: Bool
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(isStamped ? Color.button : Color.gray.opacity(0.3), lineWidth: 2)
                .frame(width: 50, height: 50)
            
            if isStamped {
                Image(systemName: "rosette")
                    .font(.system(size: 24))
                    .foregroundColor(Color.button)
            } else {
                if index == 10 {
                    Image(systemName: "gift")
                        .font(.system(size: 20))
                        .foregroundColor(.gray.opacity(0.4))
                } else {
                    Text("\(index)")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.gray.opacity(0.4))
                }
            }
        }
    }
}

