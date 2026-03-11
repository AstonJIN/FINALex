//
//  ChatView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct ChatView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var session: ChatSession
    @State private var inputText = ""
    @State private var isLoading = false
    @State private var ragSubjectFilter = "全部"
    @State private var ragLoaded = false
    @AppStorage("apiKey") private var apiKey = ""
    @AppStorage("apiEndpoint") private var apiEndpoint = "https://api.anthropic.com"
    @AppStorage("modelName") private var modelName = "claude-3-5-sonnet-20241022"

    private let chatService = ChatService()

    var body: some View {
        VStack(spacing: 0) {
            // 消息列表
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 16) {
                        // 快捷问题（仅在空会话时显示）
                        if session.messages.isEmpty {
                            quickPromptsSection
                        }

                        ForEach(session.messages.sorted(by: { $0.createdAt < $1.createdAt })) { message in
                            MessageBubble(message: message)
                                .id(message.id)
                        }

                        if isLoading {
                            HStack {
                                ProgressView()
                                    .scaleEffect(0.8)
                                Text("思考中...")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding()
                        }
                    }
                    .padding()
                }
                .onChange(of: session.messages.count) { _, _ in
                    if let lastMessage = session.messages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }

            Divider()

            // 输入框
            inputSection
        }
        .onAppear {
            Task {
                await RAGService.shared.load()
                ragLoaded = await RAGService.shared.isLoaded
            }
        }
    }

    // 快捷问题区域
    @ViewBuilder
    private var quickPromptsSection: some View {
        VStack(spacing: 16) {
            Image(systemName: "sparkles")
                .font(.system(size: 48))
                .foregroundStyle(.green)
                .padding(.top, 40)

            Text("有什么可以帮你？")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(.primary)

            if #available(macOS 26.0, *) {
                quickPromptsGrid
            } else {
                quickPromptsGridFallback
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 40)
        .padding(.bottom, 40)
    }

    // macOS 26+ 使用 glassEffect
    @available(macOS 26.0, *)
    @ViewBuilder
    private var quickPromptsGrid: some View {
        let namespace = Namespace().wrappedValue
        GlassEffectContainer(spacing: 10) {
            LazyVGrid(columns: [.init(.flexible()), .init(.flexible()), .init(.flexible())], spacing: 10) {
                ForEach(quickPrompts, id: \.0) { prompt in
                    Button(action: { sendQuickPrompt(prompt.1) }) {
                        Text(prompt.0)
                            .font(.system(size: 13))
                            .foregroundStyle(.primary)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .frame(maxWidth: .infinity)
                    }
                    .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .glassEffectID(prompt.0, in: namespace)
                }
            }
        }
    }

    // macOS 25 及以下降级方案
    @ViewBuilder
    private var quickPromptsGridFallback: some View {
        LazyVGrid(columns: [.init(.flexible()), .init(.flexible()), .init(.flexible())], spacing: 10) {
            ForEach(quickPrompts, id: \.0) { prompt in
                Button(action: { sendQuickPrompt(prompt.1) }) {
                    Text(prompt.0)
                        .font(.system(size: 13))
                        .foregroundStyle(.primary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .frame(maxWidth: .infinity)
                }
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
    }

    // 输入区域
    @ViewBuilder
    private var inputSection: some View {
        VStack(spacing: 8) {
            // RAG 状态栏
            HStack(spacing: 8) {
                if ragLoaded {
                    HStack(spacing: 4) {
                        Image(systemName: "books.vertical.fill")
                            .font(.system(size: 10))
                            .foregroundStyle(.green)
                        Text("知识库已加载")
                            .font(.system(size: 10))
                            .foregroundStyle(.secondary)
                    }

                    Picker("", selection: $ragSubjectFilter) {
                        Text("全部教材").tag("全部")
                        Text("📐 数学").tag("数学")
                        Text("💻 408").tag("408")
                    }
                    .pickerStyle(.menu)
                    .fixedSize()
                    .labelsHidden()
                    .font(.system(size: 11))
                } else {
                    HStack(spacing: 4) {
                        ProgressView().scaleEffect(0.6)
                        Text("知识库加载中...")
                            .font(.system(size: 10))
                            .foregroundStyle(.tertiary)
                    }
                }

                Spacer()
            }
            .padding(.horizontal)

            HStack(alignment: .bottom, spacing: 12) {
                TextEditor(text: $inputText)
                    .frame(minHeight: 40, maxHeight: 120)
                    .padding(8)
                    .scrollContentBackground(.hidden)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))

                if #available(macOS 26.0, *) {
                    Button(action: sendMessage) {
                        Image(systemName: isLoading ? "stop.fill" : "arrow.up")
                            .font(.system(size: 13, weight: .semibold))
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.glassProminent)
                    .buttonBorderShape(.roundedRectangle(radius: 10))
                    .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading)
                } else {
                    Button(action: sendMessage) {
                        Image(systemName: isLoading ? "stop.fill" : "arrow.up")
                            .font(.system(size: 13, weight: .semibold))
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading)
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical, 8)
    }

    private let quickPrompts: [(String, String)] = [
        ("解释知识点", "请帮我解释一个考研知识点"),
        ("生成练习题", "请为我生成一些练习题"),
        ("总结笔记", "请帮我总结这段笔记"),
        ("制定学习计划", "请帮我制定一个学习计划"),
        ("答疑解惑", "我有一个问题想请教"),
        ("复习建议", "请给我一些复习建议")
    ]

    private func sendQuickPrompt(_ prompt: String) {
        inputText = prompt
        sendMessage()
    }

    private func sendMessage() {
        let rawText = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !rawText.isEmpty else { return }

        // 创建用户消息（显示原始问题）
        let userMessage = ChatMessage(content: rawText, role: "user", session: session)
        modelContext.insert(userMessage)
        session.messages.append(userMessage)
        session.updatedAt = Date()

        inputText = ""
        isLoading = true

        // 调用 AI 服务
        Task {
            do {
                // 判断是否需要 RAG（有教材相关性的问题才检索）
                let needsRAG = ragLoaded &&
                    !rawText.contains("帮我计划") &&
                    !rawText.contains("今天") &&
                    rawText.count > 5

                let finalPrompt: String
                if needsRAG {
                    finalPrompt = await RAGService.shared.buildRAGPrompt(
                        question: rawText,
                        subject: ragSubjectFilter == "全部" ? nil : ragSubjectFilter
                    )
                } else {
                    finalPrompt = rawText
                }

                // 发送增强后的 prompt 给 AI
                let response = try await chatService.sendMessage(finalPrompt, session: session, apiKey: apiKey, apiEndpoint: apiEndpoint, modelName: modelName)

                await MainActor.run {
                    let assistantMessage = ChatMessage(content: response, role: "assistant", session: session)
                    modelContext.insert(assistantMessage)
                    session.messages.append(assistantMessage)
                    session.updatedAt = Date()
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    let errorMessage = ChatMessage(
                        content: "抱歉，发生了错误：\(error.localizedDescription)",
                        role: "assistant",
                        session: session
                    )
                    modelContext.insert(errorMessage)
                    session.messages.append(errorMessage)
                    isLoading = false
                }
            }
        }
    }
}

struct MessageBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.role == "user" {
                Spacer()
            }

            VStack(alignment: message.role == "user" ? .trailing : .leading, spacing: 4) {
                Text(message.content)
                    .padding(12)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
                    }

                Text(message.createdAt, style: .time)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: 500, alignment: message.role == "user" ? .trailing : .leading)

            if message.role == "assistant" {
                Spacer()
            }
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: ChatSession.self, ChatMessage.self, configurations: config)
    let session = ChatSession(title: "测试对话")
    container.mainContext.insert(session)

    let msg1 = ChatMessage(content: "你好", role: "user", session: session)
    let msg2 = ChatMessage(content: "你好！我是 AI 助手，很高兴为你服务。", role: "assistant", session: session)
    container.mainContext.insert(msg1)
    container.mainContext.insert(msg2)
    session.messages = [msg1, msg2]

    return ChatView(session: session)
        .modelContainer(container)
}
