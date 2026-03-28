//
//  AssistantTab.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct AssistantTab: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \ChatSession.updatedAt, order: .reverse) private var sessions: [ChatSession]
    @State private var selectedSession: ChatSession?
    @State private var showSessionList = false

    var body: some View {
        NavigationStack {
            Group {
                if let session = selectedSession {
                    iOSChatView(session: session)
                } else {
                    iOSAssistantWelcome(onStart: { session in
                        selectedSession = session
                    })
                }
            }
            .navigationTitle("AI 助手")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showSessionList = true
                    } label: {
                        Image(systemName: "clock.arrow.circlepath")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        let session = ChatSession()
                        context.insert(session)
                        selectedSession = session
                    } label: {
                        Image(systemName: "square.and.pencil")
                    }
                }
            }
            .sheet(isPresented: $showSessionList) {
                iOSSessionListSheet(sessions: sessions) { session in
                    selectedSession = session
                    showSessionList = false
                }
            }
        }
    }
}

struct iOSAssistantWelcome: View {
    @Environment(\.modelContext) private var context
    @Environment(AppConfigStore.self) private var store
    let onStart: (ChatSession) -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Spacer()
                    .frame(height: 40)

                Image(systemName: "sparkles")
                    .font(.system(size: 60))
                    .foregroundStyle(.blue)

                VStack(spacing: 8) {
                    Text("AI 学习助手")
                        .font(.title.bold())
                    Text("基于本地知识库的智能问答")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                // 快捷提问
                VStack(alignment: .leading, spacing: 12) {
                    Text("快捷提问")
                        .font(.headline)
                        .padding(.horizontal)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(store.config.quickPrompts) { prompt in
                            QuickPromptCard(prompt: prompt) {
                                let session = ChatSession()
                                context.insert(session)
                                onStart(session)
                                // 这里需要发送消息，但为了简化先只创建会话
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                Spacer()
            }
        }
    }
}

struct QuickPromptCard: View {
    let prompt: QuickPrompt
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: prompt.icon)
                    .font(.title2)
                    .foregroundStyle(.blue)
                Text(prompt.title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        }
        .buttonStyle(.plain)
    }
}

struct iOSChatView: View {
    @Bindable var session: ChatSession
    @Environment(\.modelContext) private var context
    @Environment(AppConfigStore.self) private var store
    @State private var inputText = ""
    @State private var isLoading = false
    @State private var ragFilter = "全部"
    @FocusState private var inputFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // 消息列表
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(session.messages) { msg in
                            iOSMessageBubble(message: msg)
                                .id(msg.id)
                        }
                        if isLoading {
                            iOSTypingIndicator()
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
                .onChange(of: session.messages.count) { _, _ in
                    if let last = session.messages.last {
                        withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                    }
                }
            }

            Divider()

            // 输入区
            VStack(spacing: 0) {
                // RAG 科目快捷选
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(["全部", "数学", "408", "英语"], id: \.self) { sub in
                            FilterChip(label: sub, isSelected: ragFilter == sub) {
                                ragFilter = sub
                            }
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }

                HStack(alignment: .bottom, spacing: 10) {
                    // 文本输入
                    TextField("发送消息…", text: $inputText, axis: .vertical)
                        .lineLimit(1...5)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 20))
                        .focused($inputFocused)

                    // 发送按钮
                    Button {
                        if isLoading {
                            // 停止生成
                            isLoading = false
                        } else {
                            sendMessage()
                        }
                    } label: {
                        Image(systemName: isLoading ? "stop.fill" : "arrow.up")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 36, height: 36)
                            .background(
                                inputText.isEmpty && !isLoading ? Color(.systemGray4) : Color.accentColor,
                                in: Circle()
                            )
                    }
                    .disabled(!isLoading && inputText.isEmpty)
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 8)
            }
            .background(Color(.systemBackground))
        }
    }

    func sendMessage() {
        guard !inputText.isEmpty else { return }

        let userMessage = ChatMessage(content: inputText, role: "user")
        session.messages.append(userMessage)

        let prompt = inputText
        inputText = ""
        isLoading = true

        Task {
            do {
                // 使用 RAG 增强
                let ragSubject = ragFilter == "全部" ? nil : ragFilter
                let enhancedPrompt = await RAGService.shared.buildRAGPrompt(question: prompt, subject: ragSubject)

                let assistantMessage = ChatMessage(content: "", role: "assistant", isStreaming: true)
                await MainActor.run {
                    session.messages.append(assistantMessage)
                }

                // 调用 AI 服务 - 需要传入参数
                let service = ChatService()
                let apiKey = "" // TODO: 从设置中获取
                let apiEndpoint = store.config.assistant.apiEndpoint
                let modelName = store.config.assistant.defaultModel
                let response = try await service.sendMessage(enhancedPrompt, session: session, apiKey: apiKey, apiEndpoint: apiEndpoint, modelName: modelName)

                await MainActor.run {
                    if let index = session.messages.firstIndex(where: { $0.id == assistantMessage.id }) {
                        session.messages[index].content = response
                        session.messages[index].isStreaming = false
                    }
                    session.updatedAt = Date()
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    let errorMessage = ChatMessage(content: "抱歉，发生错误：\(error.localizedDescription)", role: "assistant")
                    session.messages.append(errorMessage)
                    isLoading = false
                }
            }
        }
    }
}

struct iOSMessageBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if message.role == "user" { Spacer(minLength: 60) }

            if message.role == "assistant" {
                Image(systemName: "sparkles")
                    .font(.system(size: 12))
                    .foregroundStyle(.white)
                    .frame(width: 28, height: 28)
                    .background(Color.accentColor, in: Circle())
            }

            Text(message.content)
                .font(.system(size: 15))
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(
                    message.role == "user"
                        ? Color.accentColor
                        : Color(.systemGray6),
                    in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                )
                .foregroundStyle(message.role == "user" ? .white : .primary)

            if message.role == "assistant" { Spacer(minLength: 60) }
        }
    }
}

struct iOSTypingIndicator: View {
    @State private var animating = false

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            Image(systemName: "sparkles")
                .font(.system(size: 12))
                .foregroundStyle(.white)
                .frame(width: 28, height: 28)
                .background(Color.accentColor, in: Circle())

            HStack(spacing: 4) {
                ForEach(0..<3) { index in
                    Circle()
                        .fill(Color.secondary)
                        .frame(width: 8, height: 8)
                        .scaleEffect(animating ? 1.0 : 0.5)
                        .animation(
                            .easeInOut(duration: 0.6)
                                .repeatForever()
                                .delay(Double(index) * 0.2),
                            value: animating
                        )
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 18))

            Spacer(minLength: 60)
        }
        .onAppear { animating = true }
    }
}

struct FilterChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    isSelected ? Color.accentColor : Color(.systemGray5),
                    in: Capsule()
                )
                .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}

struct iOSSessionListSheet: View {
    let sessions: [ChatSession]
    let onSelect: (ChatSession) -> Void

    var body: some View {
        NavigationStack {
            List {
                ForEach(sessions) { session in
                    Button {
                        onSelect(session)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(session.title.isEmpty ? "新对话" : session.title)
                                .font(.system(size: 15, weight: .medium))
                            Text(session.updatedAt.formatted(.relative(presentation: .named)))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("对话历史")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AssistantTab()
        .modelContainer(sharedModelContainer)
        .environment(AppConfigStore.shared)
}
