//
//  ChatAreaView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import SwiftData

struct ChatAreaView: View {
    @Bindable var session: ChatSession
    @ObservedObject var aiService: AIService
    @Binding var showArtifacts: Bool

    var body: some View {
        VStack(spacing: 0) {
            // 顶部工具栏
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(session.displayTitle)
                        .font(.system(size: 15, weight: .semibold))

                    Text("\(session.messages.count) 条消息")
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                // Artifacts 切换按钮
                Button(action: { showArtifacts.toggle() }) {
                    Image(systemName: showArtifacts ? "sidebar.right.fill" : "sidebar.right")
                        .font(.system(size: 16))
                        .frame(width: 32, height: 32)
                }
                .buttonStyle(.borderless)
                .help("显示/隐藏 Artifacts")
            }
            .padding(.horizontal, 80)
            .padding(.vertical, 16)
            .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))

            Divider()

            // 消息列表
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 32) {
                        ForEach(session.messages) { message in
                            MessageBubbleView(message: message)
                                .id(message.id)
                        }
                    }
                    .padding(.horizontal, 80)
                    .padding(.vertical, 40)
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

            // 底部输入区
            ChatInputView(session: session, aiService: aiService)
        }
        .background(Color(nsColor: .textBackgroundColor))
    }
}
