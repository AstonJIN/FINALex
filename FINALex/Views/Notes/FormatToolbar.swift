//
//  FormatToolbar.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import AppKit
import UniformTypeIdentifiers

struct FormatToolbar: View {
    @Bindable var note: Note

    // 当前选中文字的格式状态
    @State private var isBold = false
    @State private var isItalic = false
    @State private var isUnderline = false
    @State private var currentColor: Color = .primary
    @State private var showingColorPicker = false
    @State private var showingLinkSheet = false
    @State private var linkURL = ""
    @State private var fontSize: CGFloat = 15

    // 预设颜色
    let quickColors: [(Color, NSColor)] = [
        (.primary,                    .labelColor),
        (.red,                        .systemRed),
        (.orange,                     .systemOrange),
        (.yellow,                     .systemYellow),
        (.green,                      .systemGreen),
        (Color(red:0.04,green:0.52,blue:1.0), .systemBlue),
        (.purple,                     .systemPurple),
        (Color(white: 0.5),           .secondaryLabelColor),
    ]

    var body: some View {
        HStack(spacing: 2) {
            // ── 标题级别
            Menu {
                Button("标题 1") { applyHeading(size: 24, weight: .bold) }
                Button("标题 2") { applyHeading(size: 20, weight: .semibold) }
                Button("标题 3") { applyHeading(size: 17, weight: .semibold) }
                Button("正文")   { applyHeading(size: 15, weight: .regular) }
                Button("代码块") { applyCodeBlock() }
            } label: {
                Image(systemName: "textformat.size")
                    .toolbarButtonStyle()
            }
            .menuStyle(.borderlessButton)
            .frame(width: 32)

            ToolbarDivider()

            // ── 粗体
            Button {
                toggleBold()
            } label: {
                Image(systemName: "bold")
                    .toolbarButtonStyle(active: isBold)
            }
            .keyboardShortcut("b", modifiers: .command)
            .help("粗体 ⌘B")

            // ── 斜体
            Button {
                toggleItalic()
            } label: {
                Image(systemName: "italic")
                    .toolbarButtonStyle(active: isItalic)
            }
            .keyboardShortcut("i", modifiers: .command)
            .help("斜体 ⌘I")

            // ── 下划线
            Button {
                toggleUnderline()
            } label: {
                Image(systemName: "underline")
                    .toolbarButtonStyle(active: isUnderline)
            }
            .keyboardShortcut("u", modifiers: .command)
            .help("下划线 ⌘U")

            // ── 删除线
            Button { toggleStrikethrough() } label: {
                Image(systemName: "strikethrough")
                    .toolbarButtonStyle()
            }
            .help("删除线")

            ToolbarDivider()

            // ── 列表
            Button { insertBulletList() } label: {
                Image(systemName: "list.bullet")
                    .toolbarButtonStyle()
            }
            .help("无序列表")

            Button { insertNumberedList() } label: {
                Image(systemName: "list.number")
                    .toolbarButtonStyle()
            }
            .help("有序列表")

            ToolbarDivider()

            // ── 颜色选择器
            HStack(spacing: 3) {
                ForEach(quickColors.indices, id: \.self) { i in
                    let (swiftColor, _) = quickColors[i]
                    Button {
                        applyColor(quickColors[i].1)
                    } label: {
                        Circle()
                            .fill(swiftColor)
                            .frame(width: 14, height: 14)
                            .overlay(Circle().strokeBorder(Color.primary.opacity(0.15), lineWidth: 0.5))
                    }
                    .buttonStyle(.plain)
                    .help("设置文字颜色")
                }
            }
            .padding(.horizontal, 4)

            ToolbarDivider()

            // ── 链接
            Button {
                showingLinkSheet = true
            } label: {
                Image(systemName: "link")
                    .toolbarButtonStyle()
            }
            .help("添加链接 ⌘K")
            .keyboardShortcut("k", modifiers: .command)

            // ── 插入图片
            Button { insertImage() } label: {
                Image(systemName: "photo.badge.plus")
                    .toolbarButtonStyle()
            }
            .help("插入图片")

            // ── 代码块高亮（行内代码）
            Button { toggleInlineCode() } label: {
                Image(systemName: "chevron.left.forwardslash.chevron.right")
                    .toolbarButtonStyle()
            }
            .help("行内代码")

            Spacer()

            // ── 对齐
            HStack(spacing: 2) {
                Button { setAlignment(.left) } label: {
                    Image(systemName: "text.alignleft").toolbarButtonStyle()
                }
                Button { setAlignment(.center) } label: {
                    Image(systemName: "text.aligncenter").toolbarButtonStyle()
                }
                Button { setAlignment(.right) } label: {
                    Image(systemName: "text.alignright").toolbarButtonStyle()
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
        .background(.bar)
        // 链接添加 sheet
        .sheet(isPresented: $showingLinkSheet) {
            LinkInputSheet(isPresented: $showingLinkSheet) { url, text in
                insertLink(url: url, displayText: text)
            }
        }
    }

    // ── 格式操作函数（暂时禁用，等待完整实现）

    func toggleBold() {
        // TODO: 实现粗体功能
    }

    func toggleItalic() {
        // TODO: 实现斜体功能
    }

    func toggleUnderline() {
        // TODO: 实现下划线功能
    }

    func toggleStrikethrough() {
        // TODO: 实现删除线功能
    }

    func applyColor(_ color: NSColor) {
        // TODO: 实现颜色功能
    }

    func applyHeading(size: CGFloat, weight: NSFont.Weight) {
        // TODO: 实现标题功能
    }

    func applyCodeBlock() {
        // TODO: 实现代码块功能
    }

    func toggleInlineCode() {
        // TODO: 实现行内代码功能
    }

    func insertBulletList() {
        // TODO: 实现无序列表功能
    }

    func insertNumberedList() {
        // TODO: 实现有序列表功能
    }

    func insertLink(url: String, displayText: String) {
        // TODO: 实现链接功能
    }

    func insertImage() {
        // TODO: 实现图片功能
    }

    func setAlignment(_ alignment: NSTextAlignment) {
        // TODO: 实现对齐功能
    }
}

// ── 工具栏按钮样式扩展
extension Image {
    func toolbarButtonStyle(active: Bool = false) -> some View {
        self
            .font(.system(size: 13, weight: .medium))
            .frame(width: 28, height: 26)
            .background(active ? Color.accentColor.opacity(0.15) : Color.clear,
                        in: RoundedRectangle(cornerRadius: 5))
            .foregroundStyle(active ? Color.accentColor : Color.secondary)
    }
}

struct ToolbarDivider: View {
    var body: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.12))
            .frame(width: 1, height: 18)
            .padding(.horizontal, 4)
    }
}

// 链接输入 Sheet
struct LinkInputSheet: View {
    @Binding var isPresented: Bool
    var onConfirm: (String, String) -> Void

    @State private var url = ""
    @State private var displayText = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("添加链接")
                .font(.system(size: 16, weight: .semibold))

            VStack(alignment: .leading, spacing: 6) {
                Text("URL").font(.system(size: 12)).foregroundStyle(.secondary)
                TextField("https://", text: $url)
                    .textFieldStyle(.roundedBorder)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("显示文字（可选）").font(.system(size: 12)).foregroundStyle(.secondary)
                TextField("留空则显示 URL", text: $displayText)
                    .textFieldStyle(.roundedBorder)
            }

            HStack {
                Button("取消") { isPresented = false }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("确认") {
                    guard !url.isEmpty else { return }
                    let fullURL = url.hasPrefix("http") ? url : "https://\(url)"
                    onConfirm(fullURL, displayText)
                    isPresented = false
                }
                .buttonStyle(.borderedProminent)
                .disabled(url.isEmpty)
                .keyboardShortcut(.return, modifiers: .command)
            }
        }
        .padding(24)
        .frame(width: 360)
    }
}
