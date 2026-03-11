//
//  ArtifactsPanelView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI

struct ArtifactsPanelView: View {
    let session: ChatSession

    @State private var selectedArtifact: ChatMessage?

    var artifactMessages: [ChatMessage] {
        session.messages.filter { $0.artifactContent != nil }
    }

    var body: some View {
        VStack(spacing: 0) {
            // 顶部标题
            HStack {
                Image(systemName: "doc.text.image")
                    .font(.system(size: 16))
                Text("Artifacts")
                    .font(.system(size: 15, weight: .semibold))
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))

            Divider()

            if artifactMessages.isEmpty {
                // 空状态
                VStack(spacing: 16) {
                    Image(systemName: "doc.text.image")
                        .font(.system(size: 48))
                        .foregroundStyle(.secondary)

                    Text("暂无 Artifacts")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)

                    Text("当 Claude 生成代码或文档时，会在这里显示")
                        .font(.system(size: 12))
                        .foregroundStyle(.tertiary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                // Artifacts 列表
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(artifactMessages) { message in
                            ArtifactCardView(
                                message: message,
                                isSelected: selectedArtifact?.id == message.id
                            )
                            .onTapGesture {
                                selectedArtifact = message
                            }
                        }
                    }
                    .padding(16)
                }

                // 详细视图
                if let artifact = selectedArtifact {
                    Divider()
                    ArtifactDetailView(message: artifact)
                        .frame(height: 300)
                }
            }
        }
        .background(Color(nsColor: .textBackgroundColor))
    }
}

struct ArtifactCardView: View {
    let message: ChatMessage
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: iconForType)
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)

                Text(labelForType)
                    .font(.system(size: 13, weight: .medium))

                Spacer()

                Text(message.createdAt, style: .time)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }

            if let content = message.artifactContent {
                Text(content.prefix(100))
                    .font(.system(size: 12, design: .monospaced))
                    .lineLimit(3)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(isSelected ? Color.accentColor.opacity(0.1) : Color(nsColor: .controlBackgroundColor))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(isSelected ? Color.accentColor : Color.clear, lineWidth: 2)
        )
    }

    private var iconForType: String {
        guard let type = message.artifactType else { return "doc" }
        switch type {
        case "code": return "chevron.left.forwardslash.chevron.right"
        case "markdown": return "doc.text"
        case "html": return "globe"
        default: return "doc"
        }
    }

    private var labelForType: String {
        guard let type = message.artifactType else { return "内容" }
        switch type {
        case "code": return "代码"
        case "markdown": return "文档"
        case "html": return "网页"
        default: return "内容"
        }
    }
}

struct ArtifactDetailView: View {
    let message: ChatMessage

    @State private var showCopied = false

    var body: some View {
        VStack(spacing: 0) {
            // 工具栏
            HStack {
                Text("详细内容")
                    .font(.system(size: 13, weight: .medium))

                Spacer()

                Button(action: copyContent) {
                    HStack(spacing: 4) {
                        Image(systemName: showCopied ? "checkmark" : "doc.on.doc")
                            .font(.system(size: 12))
                        Text(showCopied ? "已复制" : "复制")
                            .font(.system(size: 12))
                    }
                }
                .buttonStyle(.borderless)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))

            Divider()

            // 内容区域
            ScrollView {
                if let content = message.artifactContent {
                    Text(content)
                        .font(.system(size: 12, design: .monospaced))
                        .textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(12)
                }
            }
            .background(Color(nsColor: .textBackgroundColor))
        }
    }

    private func copyContent() {
        if let content = message.artifactContent {
            NSPasteboard.general.clearContents()
            NSPasteboard.general.setString(content, forType: .string)
            showCopied = true

            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                showCopied = false
            }
        }
    }
}
