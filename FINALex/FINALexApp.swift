//
//  FINALexApp.swift
//  FINALex
//
//  Created by Jance on 3/9/26.
//

import SwiftUI
import SwiftData

@main
struct FINALexApp: App {
    @State private var configStore = AppConfigStore.shared

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Note.self,
            ChatSession.self,
            ChatMessage.self,
            ChatProject.self,
            Todo.self,
            TodoAttachment.self,
            KnowledgePoint.self,
            WrongAnswer.self,
            DailyLog.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            // If migration fails, try to delete the old store and create a new one
            print("Migration failed, attempting to reset database: \(error)")

            // Get the store URL
            let storeURL = modelConfiguration.url
            try? FileManager.default.removeItem(at: storeURL)
            try? FileManager.default.removeItem(at: storeURL.deletingPathExtension().appendingPathExtension("sqlite-shm"))
            try? FileManager.default.removeItem(at: storeURL.deletingPathExtension().appendingPathExtension("sqlite-wal"))

            // Try again with fresh database
            do {
                return try ModelContainer(for: schema, configurations: [modelConfiguration])
            } catch {
                fatalError("Could not create ModelContainer even after reset: \(error)")
            }
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(configStore)
                .onAppear {
                    // 后台静默加载 RAG 索引，不阻塞 UI
                    Task(priority: .utility) {
                        await RAGService.shared.load()
                    }
                }
        }
        .modelContainer(sharedModelContainer)
        .defaultSize(width: 1100, height: 700)
        .windowResizability(.contentMinSize)
        .commands {
            CommandGroup(replacing: .newItem) {
                Button("新建笔记") {
                    // TODO: 实现新建笔记
                }
                .keyboardShortcut("n", modifiers: [.command])

                Button("新建对话") {
                    // TODO: 实现新建对话
                }
                .keyboardShortcut("t", modifiers: [.command])
            }
        }
    }
}
