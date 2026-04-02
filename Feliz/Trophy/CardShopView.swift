import SwiftUI
import SwiftData
import UIKit

struct CardShopView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var context
    
    @Query private var allRecords: [DailyRecord]
    @Query private var allRewards: [EarnedReward]
    
    var availableCards: Int {
        let totalStamps = allRecords.filter { $0.isGoalAchieved }.count
        let spentCards = allRewards.reduce(0) { sum, reward in sum + reward.cost }
        let spendableStamps = totalStamps - (spentCards * 10)
        return spendableStamps / 10
    }
    
    @State private var selectedTier: Int? = nil
    @State private var rewardName: String = ""
    
    @State private var selectedImage: UIImage? = nil
    @State private var showingImageSourceMenu = false
    @State private var showingImagePicker = false
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary // カメラかアルバムか
    
    var body: some View {
        NavigationStack {
            VStack {
                if selectedTier == nil {
                    shopMenu
                } else {
                    registrationForm
                }
            }
            .navigationTitle(selectedTier == nil ? "🛒 交換ショップ" : "🎁 ご褒美の登録")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark").foregroundColor(.gray)
                    }
                }
            }
            .background(Color.background.ignoresSafeArea())
        }
    }
    
    var shopMenu: some View {
        ScrollView {
            VStack(spacing: 20) {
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
                
                ShopItemRow(tier: 1, yen: 500, title: "レギュラー", icon: "cup.and.saucer.fill", color: .button, available: availableCards >= 1) {
                    selectedTier = 1
                }
                ShopItemRow(tier: 3, yen: 1500, title: "スペシャル", icon: "book.closed.fill", color: .accentColor, available: availableCards >= 3) {
                    selectedTier = 3
                }
                ShopItemRow(tier: 18, yen: 10000, title: "プレミアム", icon: "crown.fill", color: .condition5, available: availableCards >= 18) {
                    selectedTier = 18
                }
            }
            .padding(20)
        }
    }
    
    var registrationForm: some View {
        VStack(spacing: 24) {
            Button(action: {
                showingImageSourceMenu = true
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 15)
                        .fill(Color.gray.opacity(0.1))
                        .frame(height: 200)
             
                    if let uiImage = selectedImage {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 200)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            .clipped()
                    } else {
                        VStack(spacing: 8) {
                            Image(systemName: "camera.fill")
                                .font(.largeTitle)
                                .foregroundColor(.gray)
                            Text("タップして写真を追加📷✨")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .buttonStyle(.plain)
            
           
            .confirmationDialog("画像の追加方法", isPresented: $showingImageSourceMenu) {
                
                if UIImagePickerController.isSourceTypeAvailable(.camera) {
                    Button("カメラで写真を撮る") {
                        sourceType = .camera
                        showingImagePicker = true
                    }
                }
                
                Button("アルバムから選択") {
                    sourceType = .photoLibrary
                    showingImagePicker = true
                }
                
                Button("キャンセル", role: .cancel) {}
            }
            
            .sheet(isPresented: $showingImagePicker) {
                ImagePicker(sourceType: sourceType, selectedImage: $selectedImage, isPresented: $showingImagePicker)
            }
            
            TextField("何の手に入れましたか？ (例: ドリップコーヒー)", text: $rewardName)
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(color: .black.opacity(0.05), radius: 3)
            
            Spacer()
            
            Button(action: {
                if let cost = selectedTier {
                    let jpegData = selectedImage?.jpegData(compressionQuality: 0.8)
                    let newReward = EarnedReward(title: rewardName, date: Date(), cost: cost, imageData: jpegData)
                    context.insert(newReward)
                    try? context.save()
                }
                dismiss()
            }) {
                Text("交換してコレクションに追加する！")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.button)
                    .cornerRadius(12)
            }
            .disabled(rewardName.isEmpty)
            .opacity(rewardName.isEmpty ? 0.5 : 1.0)
            .padding(.bottom, 20)
        }
        .padding(.horizontal, 20)
    }
}

struct ShopItemRow: View {
    let tier: Int
    let yen: Int
    let title: String
    let icon: String
    let color: Color
    let available: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                ZStack {
                    Circle().fill(color.opacity(0.2)).frame(width: 50, height: 50)
                    Image(systemName: icon).font(.title2).foregroundColor(color)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(title)ご褒美").font(.headline).foregroundColor(available ? .text : .gray)
                    Text("\(yen)円 分").font(.subheadline).foregroundColor(available ? .gray : .gray.opacity(0.5))
                }
                Spacer()
                VStack {
                    Text("💳 \(tier)枚").font(.headline).bold().foregroundColor(available ? .accentColor : .gray.opacity(0.5))
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
            .opacity(available ? 1.0 : 0.5)
        }
        .buttonStyle(.plain)
        .disabled(!available)
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @Binding var selectedImage: UIImage?
    @Binding var isPresented: Bool
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = sourceType
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker
        init(_ parent: ImagePicker) { self.parent = parent }
        
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.selectedImage = image
            }
            parent.isPresented = false
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.isPresented = false
        }
    }
}

