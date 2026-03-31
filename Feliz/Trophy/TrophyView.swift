//
//  TrophyView.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/31.
//

import SwiftUI

struct TrophyView: View {
    @State private var totalStamps: Int = 13
    @State private var monthlyStamps: Int = 13
    @State private var currentCardStamps: Int = 3
    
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
                            
                            Divider() // 区切り線
                                .padding(.horizontal, 10)
                            
                            Text("スタンプ10個で500円のご褒美！")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding(25)
                    }
                    .padding(.horizontal, 20)
                    
                    VStack(spacing: 20) {
                        Text("全体のスタンプの累計: \(totalStamps)個")
                            .font(.headline)
                            .foregroundColor(.text)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("🥈 1,500円のご褒美まで")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                
                                Spacer()
                                
                                Text("\(totalStamps) / 30")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            
                            ProgressView(value: Double(min(totalStamps, 30)), total: 30)
                                .tint(Color.accent)
                                .scaleEffect(x: 1, y: 2, anchor: .center)
                        }
                        
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("🥇 10,000円のご褒美まで")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                
                                Spacer()
                                
                                
                                Text("\(totalStamps) / 180")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            ProgressView(value: Double(min(totalStamps, 180)), total: 180)
                                .tint(Color.condition5)
                                .scaleEffect(x: 1, y: 2, anchor: .center)
                        }
                    }
                    
                    .padding()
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

