//
//  ReminderSettingsView.swift
//  Feliz
//
//  Created by saito manaka on 2026/04/01.
//

import SwiftUI
import UserNotifications

struct ReminderSettingsView: View {
    @State private var isMorningReminderOn = true
    @State private var morningTime = Calendar.current.date(bySettingHour: 8, minute: 0, second: 0, of: Date()) ?? Date()
    
    @State private var isNightReminderOn = true
    @State private var nightTime = Calendar.current.date(bySettingHour: 22, minute: 0, second: 0, of: Date()) ?? Date()
    
    @State private var isNotificationAuthorized = false
    
    var body: some View {
        List {
            if !isNotificationAuthorized {
                Section {
                    Button(action: {
                        requestNotificationPermission()
                    }) {
                        HStack {
                            Image(systemName: "bell.badge.fill")
                                .foregroundColor(.white)
                            Text("プッシュ通知を許可する")
                                .bold()
                                .foregroundColor(.white)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.white.opacity(0.8))
                        }
                        .padding(14)
                        .background(Color.accentColor)
                        .cornerRadius(10)
                    }
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets())
                }
            }
            
                Toggle("朝の通知をオンにする", isOn: $isMorningReminderOn)
                .tint(Color.button)
                
                if isMorningReminderOn {
                    DatePicker("お知らせする時間", selection: $morningTime, displayedComponents: .hourAndMinute)
                }
            
                Toggle("夜の通知をオンにする", isOn: $isNightReminderOn)
                    .tint(Color.button)
                
                if isNightReminderOn {
                    DatePicker("お知らせする時間", selection: $nightTime, displayedComponents: .hourAndMinute)
                }
            }
        .navigationTitle("リマインダー設定")
        .scrollContentBackground(.hidden)
        .background(Color.background.ignoresSafeArea())
        .onAppear {
            checkPermissionStatus()
        }
    }
    
    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            DispatchQueue.main.async {
                self.isNotificationAuthorized = granted
            }
        }
    }
    
    func checkPermissionStatus() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                self.isNotificationAuthorized = (settings.authorizationStatus == .authorized)
            }
        }
    }
}
