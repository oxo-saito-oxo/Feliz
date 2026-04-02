//
//  Future.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/02.
//

import SwiftUI

// 未来の日付を選択したときに表示する専用のビュー
struct FutureDateMessageView: View {
    var body: some View {
        VStack(spacing: 16) {
            // 砂時計のアイコン（SF Symbols）
            Image(systemName: "hourglass")
                .font(.system(size: 40))
                .foregroundColor(.gray.opacity(0.4))
            
            // ユーザーへのメッセージ
            Text("明日のことはまだわかりません。\n今日を全力で生きて、明日を待ちましょう！✨")
                .multilineTextAlignment(.center) // 中央揃え
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding(.vertical, 40) // 上下に余白を作ってバランスを整える
    }
}
