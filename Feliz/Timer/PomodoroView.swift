import SwiftUI
import SwiftData
import AudioToolbox
import AVFoundation

struct PomodoroView: View {
    @AppStorage("todayCondition") private var todayCondition: Int = 5
    
    @Environment(\.modelContext) private var context
    @Query(sort: \PomodoroLog.date, order: .reverse) private var dbLaps: [PomodoroLog]
    
    @State private var timeRemaining: Int = 0
    @State private var isRunning: Bool = false
    @State private var audioPlayer: AVAudioPlayer?
    @State private var isBreakTime: Bool = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var todaysLogsArray: [PomodoroLog] {
        let todaysLogs = dbLaps.filter { Calendar.current.isDateInToday($0.date) }.reversed()
        return Array(todaysLogs)
    }
    
    var body: some View {
        VStack(spacing: 40) {
            VStack(spacing: 8) {
                Text(isBreakTime ? "休憩タイム☕️" : "今日の上限")
                    .font(.headline)
                    .foregroundColor(isBreakTime ? .accentColor : .text)
                
                Text("\(getWorkMinutes(for: todayCondition))分 + 休憩5分")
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
                        timeRemaining = getWorkMinutes(for: todayCondition) * 60
                        isRunning = false
                        AudioServicesPlaySystemSound(1309)
                    } else {
                        // 【作業終了（休憩突入）の処理】
                        isBreakTime = true
                        timeRemaining = 5 * 60
                        isRunning = true
                        
                        let workMins = getWorkMinutes(for: todayCondition)
                        let newLog = PomodoroLog(date: Date(), durationMinutes: workMins)
                        context.insert(newLog)
                        try? context.save()
                        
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
                        ForEach(Array(todaysLogsArray.enumerated()).reversed(), id: \.element.id) { index, log in
                            HStack {
                                Spacer().frame(width: 40)
                                
                                Text("\(index + 1)セット (\(log.durationMinutes)分集中⏳) \(log.date.formatted(date: .omitted, time: .shortened))〜")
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
        .onAppear {
            if timeRemaining == 0 {
                timeRemaining = getWorkMinutes(for: todayCondition) * 60
            }
        }
        .onChange(of: todayCondition) {
            if !isRunning && !isBreakTime {
                timeRemaining = getWorkMinutes(for: todayCondition) * 60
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
            print("「\(soundName).\(type)」が見つかりません！")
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

