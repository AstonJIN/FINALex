//
//  ChatInputView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import UniformTypeIdentifiers

struct ChatInputView: View {
    @Bindable var session: ChatSession
    @ObservedObject var aiService: AIService

    @AppStorage("modelName") private var modelName = "claude-3-5-sonnet-20241022"
    @State private var inputText = ""
    @State private var attachedFiles: [URL] = []
    @State private var isExpanded = false
    @State private var showModelPicker = false
    @FocusState private var isInputFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // 附件预览区
            if !attachedFiles.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(attachedFiles, id: \.self) { file in
                            AttachmentChipView(file: file) {
                                attachedFiles.removeAll { $0 == file }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
                .background(Color(nsColor: .controlBackgroundColor).opacity(0.3))
                Divider()
            }

            // 输入区域
            HStack(alignment: .bottom, spacing: 12) {
                // 附件按钮（改为下拉菜单）
                FileAttachMenu(
                    onFileSelected: { url in attachedFiles.append(url) },
                    onScreenshot: { takeScreenshot() }
                )

                // 文本输入框（去掉蓝色 focus ring）
                ZStack(alignment: .topLeading) {
                    // 占位文字
                    if inputText.isEmpty {
                        Text("发送消息给 AI 助手…")
                            .font(.system(size: 14))
                            .foregroundStyle(.tertiary)
                            .padding(.top, 8)
                            .padding(.leading, 5)
                            .allowsHitTesting(false)
                    }

                    TextEditor(text: $inputText)
                        .font(.system(size: 14))
                        .scrollContentBackground(.hidden)
                        .background(.clear)
                        .frame(minHeight: 36, maxHeight: 120)
                        .focused($isInputFocused)
                        .focusEffectDisabled()
                        .onSubmit {
                            if !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                sendMessage()
                            }
                        }
                }
                // 外层容器：自定义焦点样式
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color.primary.opacity(isInputFocused ? 0.06 : 0.04))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .strokeBorder(
                            isInputFocused
                                ? Color.primary.opacity(0.18)
                                : Color.primary.opacity(0.08),
                            lineWidth: isInputFocused ? 0.8 : 0.5
                        )
                )
                .animation(.easeInOut(duration: 0.18), value: isInputFocused)

                // 发送按钮（渐变色动画）
                sendButton
            }
            .padding(.horizontal, 80)
            .padding(.vertical, 16)

            // 底部状态栏重设计
            statusBar
        }
        .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))
        .onAppear {
            isInputFocused = true
        }
    }

    private var canSend: Bool {
        !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !aiService.isProcessing
    }

    // 发送按钮渐变色动画
    private var sendButton: some View {
        Button(action: sendMessage) {
            ZStack {
                if inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    Circle()
                        .fill(Color.primary.opacity(0.12))
                        .frame(width: 32, height: 32)
                } else {
                    Circle()
                        .fill(
                            LinearGradient(
                                stops: [
                                    .init(color: Color.accentColor, location: 0),
                                    .init(color: Color(red: 0.1, green: 0.4, blue: 1.0), location: 1),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 32, height: 32)
                        .shadow(
                            color: Color.accentColor.opacity(0.35),
                            radius: 8, y: 3
                        )
                }

                if aiService.isProcessing {
                    // 停止图标
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.white)
                        .frame(width: 10, height: 10)
                } else {
                    Image(systemName: "arrow.up")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(.white)
                }
            }
        }
        .buttonStyle(.plain)
        .disabled(!aiService.isProcessing && inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        .scaleEffect(inputText.isEmpty ? 0.92 : 1.0)
        .animation(.spring(response: 0.35, dampingFraction: 0.65), value: inputText.isEmpty)
        .animation(.spring(response: 0.2), value: aiService.isProcessing)
    }

    // 底部状态栏
    private var statusBar: some View {
        HStack(spacing: 0) {
            // 左侧：模型选择器
            Menu {
                Button("glm-4-flash  免费") { modelName = "glm-4-flash" }
                Button("glm-4-air") { modelName = "glm-4-air" }
                Divider()
                Button("glm-4-plus  付费") { modelName = "glm-4-plus" }
            } label: {
                HStack(spacing: 4) {
                    // 状态指示点
                    Circle()
                        .fill(Color.green)
                        .frame(width: 5, height: 5)
                    Text(modelName)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(.secondary)
                    Image(systemName: "chevron.up.chevron.down")
                        .font(.system(size: 8))
                        .foregroundStyle(.quaternary)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 6))
            }
            .menuStyle(.borderlessButton)
            .fixedSize()

            Spacer()

            // 右侧：字数 + 快捷键提示（聚焦时才显示快捷键）
            HStack(spacing: 10) {
                if isInputFocused && !inputText.isEmpty {
                    // 字数
                    Text("\(inputText.count)")
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundStyle(.quaternary)
                        .transition(.opacity)
                }

                if isInputFocused {
                    // 快捷键提示
                    HStack(spacing: 6) {
                        StatusKeyHint(key: "⌘↩", desc: "发送")
                        StatusKeyHint(key: "⇧↩", desc: "换行")
                    }
                    .transition(.opacity.combined(with: .move(edge: .trailing)))
                }
            }
            .animation(.easeInOut(duration: 0.2), value: isInputFocused)
        }
        .padding(.horizontal, 80)
        .padding(.bottom, 10)
        .padding(.top, 2)
    }

    private func sendMessage() {
        let trimmedText = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedText.isEmpty else { return }

        let userMessage = ChatMessage(
            content: trimmedText,
            role: "user",
            attachments: attachedFiles.map { $0.lastPathComponent }
        )

        session.messages.append(userMessage)
        session.updatedAt = Date()

        // 自动生成标题
        if session.title.isEmpty && session.messages.count == 1 {
            session.title = String(trimmedText.prefix(50))
        }

        let messageContent = trimmedText
        inputText = ""
        attachedFiles.removeAll()

        Task {
            try? await aiService.streamMessage(messageContent, session: session)
        }
    }

    private func takeScreenshot() {
        // 调用系统截图工具（交互式区域截图）
        let task = Process()
        task.launchPath = "/usr/sbin/screencapture"
        task.arguments = ["-i", "-c"]  // -i 交互式, -c 复制到剪贴板
        task.launch()
        task.waitUntilExit()

        // 从剪贴板读取截图
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            if let image = NSPasteboard.general.readObjects(forClasses: [NSImage.self]) as? [NSImage],
               let screenshot = image.first {
                // 保存到临时文件
                let tempDir = FileManager.default.temporaryDirectory
                let fileName = "截图_\(Date().formatted(.dateTime.hour().minute().second())).png"
                let fileURL = tempDir.appendingPathComponent(fileName)

                if let tiffData = screenshot.tiffRepresentation,
                   let bitmapImage = NSBitmapImageRep(data: tiffData),
                   let pngData = bitmapImage.representation(using: .png, properties: [:]) {
                    try? pngData.write(to: fileURL)
                    attachedFiles.append(fileURL)
                }
            }
        }
    }

    private func selectFiles() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.allowedContentTypes = [.item]

        if panel.runModal() == .OK {
            attachedFiles.append(contentsOf: panel.urls)
        }
    }

    private func selectImages() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        panel.allowedContentTypes = [.image]

        if panel.runModal() == .OK {
            attachedFiles.append(contentsOf: panel.urls)
        }
    }
}

// 状态栏快捷键提示组件
struct StatusKeyHint: View {
    let key: String
    let desc: String
    var body: some View {
        HStack(spacing: 3) {
            Text(key)
                .font(.system(size: 10, weight: .medium))
                .padding(.horizontal, 4)
                .padding(.vertical, 1)
                .background(Color.primary.opacity(0.07), in: RoundedRectangle(cornerRadius: 3))
                .foregroundStyle(.quaternary)
            Text(desc)
                .font(.system(size: 10))
                .foregroundStyle(.quaternary)
        }
    }
}

// 附件按钮菜单组件
struct FileAttachMenu: View {
    let onFileSelected: (URL) -> Void
    let onScreenshot: () -> Void

    @State private var showingFilePicker = false
    @State private var showingImagePicker = false
    @State private var isHovered = false

    var body: some View {
        Menu {
            // 上传文件
            Button {
                let panel = NSOpenPanel()
                panel.allowsMultipleSelection = true
                panel.canChooseDirectories = false
                panel.allowedContentTypes = [.item]
                if panel.runModal() == .OK {
                    panel.urls.forEach { onFileSelected($0) }
                }
            } label: {
                HStack {
                    Image(systemName: "doc.fill")
                    Text("上传文件")
                    Text("PDF、Word、文本等")
                        .foregroundStyle(.secondary)
                }
            }

            // 上传图片
            Button {
                let panel = NSOpenPanel()
                panel.allowsMultipleSelection = true
                panel.canChooseDirectories = false
                panel.allowedContentTypes = [.image]
                if panel.runModal() == .OK {
                    panel.urls.forEach { onFileSelected($0) }
                }
            } label: {
                HStack {
                    Image(systemName: "photo.fill")
                    Text("上传图片")
                }
            }

            Divider()

            // 截图（截取当前屏幕区域）
            Button {
                onScreenshot()
            } label: {
                HStack {
                    Image(systemName: "camera.viewfinder")
                    Text("截图")
                    Text("⇧⌘4")
                        .foregroundStyle(.secondary)
                }
            }

        } label: {
            HStack(spacing: 3) {
                Image(systemName: "paperclip")
                    .font(.system(size: 14))
                Image(systemName: "chevron.up")
                    .font(.system(size: 8, weight: .semibold))
            }
            .foregroundStyle(isHovered ? .primary : .secondary)
            .frame(width: 36, height: 32)
            .background(
                isHovered ? Color.primary.opacity(0.08) : .clear,
                in: RoundedRectangle(cornerRadius: 8)
            )
        }
        .menuStyle(.borderlessButton)
        .fixedSize()
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.12), value: isHovered)
    }
}

struct AttachmentChipView: View {
    let file: URL
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: iconForFile)
                .font(.system(size: 12))

            Text(file.lastPathComponent)
                .font(.system(size: 12))
                .lineLimit(1)

            Button(action: onRemove) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.borderless)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color(nsColor: .controlBackgroundColor))
        .cornerRadius(8)
    }

    private var iconForFile: String {
        if let uti = UTType(filenameExtension: file.pathExtension) {
            if uti.conforms(to: .image) {
                return "photo"
            } else if uti.conforms(to: .pdf) {
                return "doc.text"
            } else if uti.conforms(to: .sourceCode) {
                return "chevron.left.forwardslash.chevron.right"
            }
        }
        return "doc"
    }
}
