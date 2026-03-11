//
//  RichTextEditor.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import AppKit

// NSTextView 的 SwiftUI 包装（用于独立窗口编辑器）
struct RichTextEditor: NSViewRepresentable {
    @Bindable var note: Note
    var font: NSFont = .systemFont(ofSize: 15)

    func makeCoordinator() -> Coordinator {
        Coordinator(note: note)
    }

    func makeNSView(context: Context) -> NSScrollView {
        let scrollView = NSTextView.scrollableTextView()
        guard let textView = scrollView.documentView as? NSTextView else {
            return scrollView
        }

        // 基础配置
        textView.delegate = context.coordinator
        textView.isEditable = true
        textView.isSelectable = true
        textView.isRichText = true
        textView.allowsUndo = true
        textView.usesFindBar = true
        textView.isAutomaticSpellingCorrectionEnabled = false
        textView.isAutomaticQuoteSubstitutionEnabled = false
        textView.isAutomaticDashSubstitutionEnabled = false

        // 支持图片拖拽
        textView.importsGraphics = true

        // 字体和颜色（跟随系统深浅色）
        textView.font = font
        textView.textColor = .labelColor
        textView.backgroundColor = .clear
        textView.drawsBackground = false

        // 内边距
        textView.textContainerInset = NSSize(width: 8, height: 12)

        // 允许图片粘贴
        textView.registerForDraggedTypes([
            .fileURL, .tiff, .png, .fileContents
        ])

        // 初始内容
        let initialContent = note.attributedString()
        if !initialContent.string.isEmpty {
            textView.textStorage?.setAttributedString(initialContent)
        }

        scrollView.hasVerticalScroller = true
        scrollView.autohidesScrollers = true
        scrollView.drawsBackground = false
        scrollView.backgroundColor = .clear

        context.coordinator.textView = textView

        return scrollView
    }

    func updateNSView(_ scrollView: NSScrollView, context: Context) {
        // 不需要更新，内容由用户编辑
    }

    class Coordinator: NSObject, NSTextViewDelegate {
        var note: Note
        weak var textView: NSTextView?
        private var saveTask: Task<Void, Never>?

        init(note: Note) {
            self.note = note
        }

        func textDidChange(_ notification: Notification) {
            guard let tv = notification.object as? NSTextView else { return }
            let attrStr = tv.attributedString()

            // 更新笔记内容
            note.updateContent(attrStr)
            note.updatedAt = Date()

            // 防抖保存
            saveTask?.cancel()
            saveTask = Task {
                try? await Task.sleep(nanoseconds: 500_000_000)
                // 保存会在 modelContext 中自动处理
            }
        }
    }
}
