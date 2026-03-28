//
//  ToolsTab.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct ToolsTab: View {
    var body: some View {
        NavigationStack {
            List {
                Section("学习工具") {
                    NavigationLink(destination: iOSNotesView()) {
                        Label("笔记本", systemImage: "note.text")
                    }
                    NavigationLink(destination: iOSWrongAnswerView()) {
                        Label("错题本", systemImage: "exclamationmark.triangle.fill")
                    }
                    NavigationLink(destination: iOSTodoView()) {
                        Label("待办事项", systemImage: "checklist")
                    }
                    NavigationLink(destination: iOSDailyLogView()) {
                        Label("每日打卡", systemImage: "calendar.badge.checkmark")
                    }
                }

                Section("计时器") {
                    NavigationLink(destination: PomodoroView()) {
                        Label("番茄钟", systemImage: "timer")
                    }
                }
            }
            .navigationTitle("工具")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    ToolsTab()
        .modelContainer(sharedModelContainer)
}
