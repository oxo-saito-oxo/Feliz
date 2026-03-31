import SwiftUI
import AudioToolbox
import AVFoundation

struct PomodoroView: View {
    @State private var currentCondition: Int = 5
    @State private var timeRemaining: Int = 25 * 60
    @State private var isRunning: Bool = false
    @State private var audioPlayer: AVAudioPlayer?
    @State private var isBreakTime: Bool = false
    
    @State private var laps: [String] = [
        "1セット 2026/3/29 09:30~",
        "2セット 2026/3/29 10:30~"
    ]
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack(spacing: 40) {
            VStack(spacing: 8) {
                Text(isBreakTime ? "休憩タイム☕️" : "今日の上限")
                    .font(.headline)
                    .foregroundColor(isBreakTime ? .accentColor : .text)
                
                let workMinutes = getWorkMinutes(for: currentCondition)
                Text("\(workMinutes)分 + 休憩5分 × 12セット")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.top, 60)
            
            Spacer()
            
            Text(timeString(from: timeRemaining))
                .font(.system(size: 80, weight: .light).monospacedDigit())
                .foregroundColor(isBreakTime ? .accentColor : .text)
            
            Spacer()
            
            HStack(spacing: 40) {
                Button(action: {
                    isRunning.toggle()
                }) {
                    Text(isRunning ? "一時停止" : "スタート")
                        .font(.system(size: 16, weight: .bold))
                        .frame(width: 100, height: 100)
                        .background(Color.gray.opacity(0.2))
                        .foregroundColor(.text)
                        .clipShape(Circle())
                }
                
                Button(action: {
                    if isBreakTime {
                        isBreakTime = false
                        timeRemaining = getWorkMinutes(for: currentCondition) * 60
                        isRunning = false
                        AudioServicesPlaySystemSound(1309)
                    } else {
                        isBreakTime = true
                        timeRemaining = 5 * 60
                        isRunning = true
                        
                        let formatter = DateFormatter()
                        formatter.dateFormat = "yyyy/MM/dd HH:mm"
                        
                        let timeText = formatter.string(from: Date())
                        
                        laps.insert("\(laps.count + 1)セット \(timeText)〜", at: 0)
                        
                        playSound(soundName: "木琴", type: "mp3")
                    }
                }) {
                    Text(isBreakTime ? "休憩完了" : "作業終了")
                        .font(.system(size: 16, weight: .bold))
                        .frame(width: 100, height: 100)
                        .background(Color.button)
                        .foregroundColor(.text)
                        .clipShape(Circle())
                }
            }
            
            Spacer()
            
            VStack(alignment: .leading, spacing: 16) {
                Text("今日の記録")
                    .font(.headline)
                    .foregroundColor(.text)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(laps, id: \.self) { lap in
                            HStack {
                                Spacer().frame(width: 60)
                                Text(lap)
                                    .font(.subheadline)
                                    .foregroundColor(.text)
                                Spacer()
                            }
                        }
                    }
                }
                .frame(maxHeight: 150)
            }
            .padding(.bottom, 80)
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(isBreakTime ? Color.accentColor.opacity(0.1) : Color.background)
        .ignoresSafeArea()
        
        .onReceive(timer) { _ in
            if isRunning && timeRemaining > 0 {
                timeRemaining -= 1
            } else if isRunning && timeRemaining == 0 {
                isRunning = false
            }
        }
    }
    
    func playSound(soundName: String, type: String) {
        if let path = Bundle.main.path(forResource: soundName, ofType: type) {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                audioPlayer?.play()
            } catch {
                print("音の再生に失敗しました")
            }
        } else {
            print("「\(soundName).\(type)」が見つかりません！ドラッグ＆ドロップでXcodeに入れましたか？")
        }
    }
}

func timeString(from totalSeconds: Int) -> String {
    let minutes = (totalSeconds % 3600) / 60
    let seconds = totalSeconds % 60
    return String(format: "%02d:%02d", minutes, seconds)
}

func getWorkMinutes(for condition: Int) -> Int {
    switch condition {
    case 5: return 25
    case 4: return 20
    case 3: return 15
    case 2: return 10
    case 1: return  5
    default: return 15
    }
}

