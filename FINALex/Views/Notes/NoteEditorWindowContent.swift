import SwiftUI
import SwiftData
import AppKit

struct NoteEditorWindowContent: View {
    @Bindable var note: Note
    @Environment(\.modelContext) private var context
    @State private var saveTimer: Timer?
    @State private var window: NSWindow?

    var body: some View {
        VStack(spacing: 0) {
            // 标题栏区域（在 fullSizeContentView 下手动布局）
            HStack(spacing: 12) {
                // 科目标签
                Picker("", selection: $note.subject) {
                    Text("数学").tag("math")
                    Text("英语").tag("english")
                    Text("408").tag("408")
                    Text("政治").tag("politics")
                    Text("其他").tag("other")
                }
                .pickerStyle(.menu)
                .fixedSize()
                .labelsHidden()

                // 章节
                TextField("章节（可选）", text: Binding(
                    get: { note.chapter },
                    set: { note.chapter = $0 }
                ))
                .textFieldStyle(.plain)
                .font(.system(size: 12))
                .foregroundStyle(.secondary)

                Spacer()

                // 最后保存时间
                Text("已保存 \(note.updatedAt.formatted(.relative(presentation: .named)))")
                    .font(.system(size: 11))
                    .foregroundStyle(.quaternary)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(.bar)

            Divider()

            // 格式工具栏
            FormatToolbar(note: note)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(.bar)

            Divider()

            // 标题
            TextField("笔记标题", text: $note.title)
                .font(.system(size: 22, weight: .bold))
                .textFieldStyle(.plain)
                .padding(.horizontal, 24)
                .padding(.top, 20)
                .padding(.bottom, 8)
                .onChange(of: note.title) { autoSave() }

            // 正文编辑器
            RichTextEditor(note: note)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.horizontal, 16)
        }
        .frame(minWidth: 520, minHeight: 400)
        .background(WindowAccessor(window: $window))
        .onChange(of: note.title) {
            window?.title = note.title.isEmpty ? "新笔记" : note.title
        }
    }

    func autoSave() {
        saveTimer?.invalidate()
        saveTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { _ in
            try? context.save()
        }
    }
}

// Helper to capture the window reference safely
struct WindowAccessor: NSViewRepresentable {
    @Binding var window: NSWindow?

    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        DispatchQueue.main.async {
            self.window = view.window
        }
        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        if window == nil {
            DispatchQueue.main.async {
                self.window = nsView.window
            }
        }
    }
}
