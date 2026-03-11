//
//  ContentView.swift
//  FINALex
//
//  Created by Jance on 3/9/26.
//

import SwiftUI
import SwiftData

enum NavigationItem: Hashable {
    case home
    case timeline
    case todo
    case ecnu
    case math
    case english
    case cs408
    case politics
    case assistant
    case notes
    case wrongAnswers
    case dailyCheckIn
    case bookshelf
    case settings
}

struct ContentView: View {
    @State private var selectedItem: NavigationItem? = .home
    @State private var columnVisibility: NavigationSplitViewVisibility = .all

    var body: some View {
        ZStack {
            // Layer 1: 背景（渐变光晕）
            MeshGradientBackground()
                .ignoresSafeArea()

            // Layer 2: 内容
            NavigationSplitView(columnVisibility: $columnVisibility) {
                SidebarView(selectedItem: $selectedItem)
                    .navigationSplitViewColumnWidth(min: 180, ideal: 210, max: 240)
            } detail: {
                DetailView(selectedItem: selectedItem)
            }
            .navigationSplitViewStyle(.balanced)
        }
        .frame(minWidth: 900, minHeight: 560)
    }
}

struct DetailView: View {
    let selectedItem: NavigationItem?

    var body: some View {
        Group {
            switch selectedItem {
            case .home:
                HomeView()
            case .timeline:
                TimelineView()
            case .todo:
                TodoListView()
            case .ecnu:
                ECNUView()
            case .math:
                MathView()
            case .english:
                EnglishView()
            case .cs408:
                CS408View()
            case .politics:
                PoliticsView()
            case .assistant:
                AssistantView()
            case .notes:
                NotesView()
            case .wrongAnswers:
                WrongAnswersView()
            case .dailyCheckIn:
                DailyCheckInView()
            case .bookshelf:
                BookshelfView()
            case .settings:
                SettingsView()
            case .none:
                Text("请从侧边栏选择一个项目")
                    .foregroundColor(.secondary)
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [Note.self, ChatSession.self, ChatMessage.self, ChatProject.self, Todo.self, KnowledgePoint.self, WrongAnswer.self, DailyLog.self], inMemory: true)
}
