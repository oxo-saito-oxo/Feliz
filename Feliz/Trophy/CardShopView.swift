//
//  CardShopView.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/31.
//

import SwiftUI

// ========================================================
// ▼ 新しい画面：右上の「＋」を押すと出てくる【交換ショップ ＆ 写真登録】
// ========================================================
struct CardShopView: View {
    @Environment(\.dismiss) var dismiss // この画面（シート）を下へ閉じる魔法
    
    // 【ダミーデータ】お財布の中にある「コンプリート済みのカード💳」の枚数
    @State private var availableCards: Int = 5
    
    // 1枚、3枚、18枚の「どれを選んだか？」を記憶するスイッチ。（最初は未選択なので nil）
    @State private var selectedTier: Int? = nil
    @State private var rewardName: String = "" // 入力されたご褒美の名前
    
    var body: some View {
        NavigationStack {
            VStack {
                // まだどれにするか選んでいない時は「ショップのメニュー」を見せる
                if selectedTier == nil {
                    shopMenu
                }
                // メニューを選んだ後は「写真＆名前の登録フォーム」に切り替わる！
                else {
                    registrationForm
                }
            }
            // 選んだ画面に合わせてタイトルが自動で変わります！
            .navigationTitle(selectedTier == nil ? "🛒 交換ショップ" : "🎁 ご褒美の登録")
            .navigationBarTitleDisplayMode(.inline)
            
            // シートの左上に「キャンセル（閉じる）」ボタンを付ける
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.gray)
                    }
                }
            }
            .background(Color.background.ignoresSafeArea())
        }
    }
    
    // ----------------------------------------------------
    // 【A】ショップのメニュー画面（前半）
    // ----------------------------------------------------
    var shopMenu: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 今持っているカードの枚数（お財布）を表示
                HStack {
                    Text("使えるコンプリートカード")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Spacer()
                    Text("💳 \(availableCards)枚")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.accentColor)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .black.opacity(0.05), radius: 3)
                
                // お店のメニューリスト（自作パーツ ShopItemRow に情報を持たせる）
                ShopItemRow(tier: 1, yen: 500, title: "レギュラー", icon: "cup.and.saucer.fill", color: .button, available: availableCards >= 1) {
                    selectedTier = 1 // 1枚消費コースを選択！
                }
                
                ShopItemRow(tier: 3, yen: 1500, title: "スペシャル", icon: "book.closed.fill", color: .accentColor, available: availableCards >= 3) {
                    selectedTier = 3 // 3枚消費コースを選択！
                }
                
                ShopItemRow(tier: 18, yen: 10000, title: "プレミアム", icon: "crown.fill", color: .condition5, available: availableCards >= 18) {
                    selectedTier = 18 // 18枚消費コースを選択！
                }
            }
            .padding(20)
        }
    }
    
    // ----------------------------------------------------
    // 【B】登録フォーム画面（後半：メニュー選択後）
    // ----------------------------------------------------
    var registrationForm: some View {
        VStack(spacing: 24) {
            
            Text("💳 \(selectedTier!)枚 を消費して登録しますか？")
                .font(.headline)
                .padding(.top, 20)
            
            // ▼ 写真エリア（今の時点では仮のグレーの四角です）
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.gray.opacity(0.1))
                    .frame(height: 200)
                
                VStack(spacing: 8) {
                    Image(systemName: "camera.fill")
                        .font(.largeTitle)
                        .foregroundColor(.gray)
                    Text("写真をアップロード")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            // 名前を入力する場所
            TextField("何の手に入れましたか？ (例: ドリップコーヒー)", text: $rewardName)
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(color: .black.opacity(0.05), radius: 3)
            
            Spacer()
            
            // ▼ 決定ボタン
            Button(action: {
                // 本来はここで「本物のデータベースのカード枚数から消費」＋「コレクションに追加」の保存処理をします！
                print("【交換完了】\(rewardName) (カードを \(selectedTier!)枚 消費しました)")
                dismiss() // シートを閉じる
            }) {
                Text("交換してコレクションに追加する！")
                    .font(.headline)
                    .foregroundColor(.text)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.button)
                    .cornerRadius(12)
            }
            // ▼ 空っぽの時はボタンを押せなく（無効化）するスマートな設定
            .disabled(rewardName.isEmpty)
            .opacity(rewardName.isEmpty ? 0.5 : 1.0)
            .padding(.bottom, 20)
        }
        .padding(.horizontal, 20)
    }
}

// ----------------------------------------------------
// ショップに並んでいる「商品１個分」の見た目を作る専用パーツ
// ----------------------------------------------------
struct ShopItemRow: View {
    let tier: Int         // 何枚必要か（1, 3, 18）
    let yen: Int          // 何円分か（500, 1500, 10000）
    let title: String     // レギュラーなどの名前
    let icon: String      // アイコン名
    let color: Color      // テーマカラー
    let available: Bool   // お財布のカードが足りているかどうか！
    let action: () -> Void// 押した時の処理
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // 左側のアイコン
                ZStack {
                    Circle()
                        .fill(color.opacity(0.2))
                        .frame(width: 50, height: 50)
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(color)
                }
                
                // 真ん中の文字たち
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(title)ご褒美")
                        .font(.headline)
                        .foregroundColor(available ? .text : .gray) // 買えない時はグレーになる
                    Text("\(yen)円 分")
                        .font(.subheadline)
                        .foregroundColor(available ? .gray : .gray.opacity(0.5))
                }
                
                Spacer()
                
                // 右側のカード消費数
                VStack {
                    Text("💳 \(tier)枚")
                        .font(.headline)
                        .bold()
                        .foregroundColor(available ? .accentColor : .gray.opacity(0.5))
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
            // ▼ 手持ちのカードが足りない時は少し透明にして押せなくする魔法！！
            .opacity(available ? 1.0 : 0.5)
        }
        .buttonStyle(.plain) // ボタン標準の青くなる色を打ち消す
        .disabled(!available) // 実質的にタップ無効化にする
    }
}

