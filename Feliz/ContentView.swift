//
//  ContentView.swift
//  Feliz
//
//  Created by saito manaka on 2026/03/29.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                }
                .tag(0)
            Text("スタンプ画面(仮)")
                .tabItem {
                    Image(systemName: "paintbrush")
                }
                .tag(1)
            Text("タイマー画面(仮)")
                .tabItem {
                    Image(systemName: "clock")
                }.tag(2)
            Text("ToDo画面(仮)")
                .tabItem {
                    Image(systemName: "list.bullet")
                }
                .tag(3)
            Text("設定画面(仮)")
                .tabItem {
                    Image(systemName: "gear")
                }
                .tag(4)
        }
        .accentColor(.accent)
    }
}
