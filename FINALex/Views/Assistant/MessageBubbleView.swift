//
//  MessageBubbleView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI

struct MessageBubbleView: View {
    let message: ChatMessage

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // 头像
            Circle()
                .fill(message.role == "user" ? Color.blue.gradient : Color.purple.gradient)
                .frame(width: 32, height: 32)
                .overlay {
                    Image(systemName: message.role == "user" ? "person.fill" : "sparkles")
                        .font(.system(size: 14))
                        .foregroundStyle(.white)
                }

            VStack(alignment: .leading, spacing: 8) {
                // 角色标签
                Text(message.role == "user" ? "你" : "Claude")
                    .font(.system(size: 13, weight: .semibold))

                // 消息内容（支持 LaTeX 公式）
                if message.isStreaming {
                    HStack(spacing: 4) {
                        Text(message.content)
                            .font(.system(size: 14))
                            .textSelection(.enabled)

                        // 流式输出光标
                        Rectangle()
                            .fill(Color.accentColor)
                            .frame(width: 2, height: 16)
                            .opacity(0.8)
                    }
                } else {
                    MarkdownTextView(content: message.content)
                }

                // 附件显示
                if !message.attachments.isEmpty {
                    HStack(spacing: 8) {
                        ForEach(message.attachments, id: \.self) { attachment in
                            HStack(spacing: 6) {
                                Image(systemName: "paperclip")
                                    .font(.system(size: 12))
                                Text(attachment)
                                    .font(.system(size: 12))
                                    .lineLimit(1)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color(nsColor: .controlBackgroundColor))
                            .cornerRadius(6)
                        }
                    }
                }

                // Artifact 预览
                if let artifactContent = message.artifactContent,
                   let artifactType = message.artifactType {
                    ArtifactPreviewView(content: artifactContent, type: artifactType)
                }

                // 时间戳
                Text(message.createdAt, style: .time)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 16)
    }
}

struct ArtifactPreviewView: View {
    let content: String
    let type: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: iconForType)
                    .font(.system(size: 12))
                Text(labelForType)
                    .font(.system(size: 12, weight: .medium))
                Spacer()
                Button(action: {}) {
                    Image(systemName: "arrow.up.right.square")
                        .font(.system(size: 12))
                }
                .buttonStyle(.borderless)
            }
            .foregroundStyle(.secondary)

            Text(content.prefix(200))
                .font(.system(size: 12, design: .monospaced))
                .lineLimit(5)
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(nsColor: .textBackgroundColor))
                .cornerRadius(8)
        }
        .padding(12)
        .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))
        .cornerRadius(10)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.accentColor.opacity(0.3), lineWidth: 1)
        )
    }

    private var iconForType: String {
        switch type {
        case "code": return "chevron.left.forwardslash.chevron.right"
        case "markdown": return "doc.text"
        case "html": return "globe"
        default: return "doc"
        }
    }

    private var labelForType: String {
        switch type {
        case "code": return "代码"
        case "markdown": return "文档"
        case "html": return "网页"
        default: return "内容"
        }
    }
}
