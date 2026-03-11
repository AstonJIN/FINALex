import SwiftUI
import AppKit
import SwiftData

// 打开笔记编辑器独立窗口
class NoteWindowManager {
    static let shared = NoteWindowManager()
    private var openWindows: [UUID: NSWindow] = [:]

    func open(note: Note, modelContext: ModelContext) {
        // 如果已经有这个笔记的窗口，激活它
        if let existing = openWindows[note.id] {
            existing.makeKeyAndOrderFront(nil)
            return
        }

        let editorView = NoteEditorWindowContent(note: note)
            .modelContainer(modelContext.container)

        let hostingView = NSHostingView(rootView: editorView)

        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 820, height: 640),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        window.title = note.title.isEmpty ? "新笔记" : note.title
        window.titleVisibility = .visible
        window.titlebarAppearsTransparent = false
        window.contentView = hostingView
        window.setFrameAutosaveName("NoteEditor-\(note.id)")
        window.minSize = NSSize(width: 600, height: 480)
        window.center()
        window.makeKeyAndOrderFront(nil)

        // 记录窗口，窗口关闭时清理
        openWindows[note.id] = window

        // 监听窗口关闭
        NotificationCenter.default.addObserver(
            forName: NSWindow.willCloseNotification,
            object: window,
            queue: .main
        ) { [weak self] _ in
            self?.openWindows.removeValue(forKey: note.id)
        }
    }

    func closeAll() {
        openWindows.values.forEach { $0.close() }
        openWindows.removeAll()
    }
}
