//
//  FINALexIOSApp.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

@main
struct FINALexIOSApp: App {
    var body: some Scene {
        WindowGroup {
            iOSRootView()
                .modelContainer(sharedModelContainer)
                .environment(AppConfigStore.shared)
                .onAppear {
                    Task(priority: .utility) {
                        await RAGService.shared.load()
                    }
                }
        }
    }
}

var sharedModelContainer: ModelContainer = {
    let schema = Schema([
        Note.self,
        Todo.self,
        TodoAttachment.self,
        WrongAnswer.self,
        DailyLog.self,
        ChatSession.self,
        ChatMessage.self,
        ChatProject.self,
        KnowledgePoint.self
    ])
    let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

    do {
        return try ModelContainer(for: schema, configurations: [modelConfiguration])
    } catch {
        fatalError("Could not create ModelContainer: \(error)")
    }
}()
