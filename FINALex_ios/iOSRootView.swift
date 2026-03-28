//
//  iOSRootView.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct iOSRootView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeTab()
                .tabItem { Label("首页", systemImage: "house.fill") }
                .tag(0)

            StudyTab()
                .tabItem { Label("备考", systemImage: "calendar.badge.clock") }
                .tag(1)

            ToolsTab()
                .tabItem { Label("工具", systemImage: "pencil.and.list.clipboard") }
                .tag(2)

            AssistantTab()
                .tabItem { Label("AI", systemImage: "sparkles") }
                .tag(3)

            ProfileTab()
                .tabItem { Label("我的", systemImage: "person.fill") }
                .tag(4)
        }
        .tint(.accentColor)
    }
}

#Preview {
    iOSRootView()
        .modelContainer(sharedModelContainer)
        .environment(AppConfigStore.shared)
}
