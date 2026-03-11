//
//  AssistantView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import SwiftData

struct AssistantView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \ChatSession.updatedAt, order: .reverse) private var sessions: [ChatSession]
    @Query private var projects: [ChatProject]

    @StateObject private var aiService = AIService()
    @State private var selectedSession: ChatSession?
    @State private var showArtifacts = false

    var body: some View {
        HStack(spacing: 0) {
            // 左侧会话列表
            SessionSidebarView(
                sessions: sessions,
                projects: projects,
                selectedSession: $selectedSession,
                onNewChat: createNewSession,
                onDeleteSession: deleteSession
            )
            .frame(minWidth: 200, idealWidth: 260, maxWidth: 300)

            Divider()

            // 中间对话区域
            if let session = selectedSession {
                ChatAreaView(
                    session: session,
                    aiService: aiService,
                    showArtifacts: $showArtifacts
                )
            } else {
                EmptyStateView(onNewChat: createNewSession)
            }

            // 右侧 Artifacts 面板
            if showArtifacts, let session = selectedSession {
                Divider()
                ArtifactsPanelView(session: session)
                    .frame(width: 400)
            }
        }
        .onAppear {
            if selectedSession == nil, let first = sessions.first {
                selectedSession = first
            }
        }
    }

    private func createNewSession() {
        let newSession = ChatSession(title: "")
        modelContext.insert(newSession)
        selectedSession = newSession
    }

    private func deleteSession(_ session: ChatSession) {
        modelContext.delete(session)
        if selectedSession?.id == session.id {
            selectedSession = sessions.first
        }
    }
}

struct EmptyStateView: View {
    let onNewChat: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "bubble.left.and.bubble.right")
                .font(.system(size: 64))
                .foregroundStyle(.secondary)

            Text("开始新对话")
                .font(.title2)
                .fontWeight(.semibold)

            Button(action: onNewChat) {
                Label("新建对话", systemImage: "plus.circle.fill")
                    .font(.headline)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(nsColor: .textBackgroundColor))
    }
}
