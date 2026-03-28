# 修复两个布局问题
# Claude Code 执行指令

---

## 问题 1：笔记编辑器 → 改为独立弹出窗口

### 原因分析
`NavigationSplitView` 三栏模式下，detail 列宽度不足时会 overlay 遮住 content 列。
最优解：点击笔记后，编辑器在**独立的 NSWindow** 中打开，完全不影响主窗口布局。
这也符合 macOS 的设计惯例（Notes.app、Xcode 等都支持在独立窗口编辑）。

---

### 实现方案

#### 新建 `Views/Notes/NoteEditorWindow.swift`

```swift
import SwiftUI
import AppKit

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
            contentRect: NSRect(x: 0, y: 0, width: 780, height: 600),
            styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )
        window.title = note.title.isEmpty ? "新笔记" : note.title
        window.titlebarAppearsTransparent = false
        window.contentView = hostingView
        window.setFrameAutosaveName("NoteEditor-\(note.id)")
        window.minSize = NSSize(width: 520, height: 400)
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
```

#### 新建 `Views/Notes/NoteEditorWindowContent.swift`

```swift
import SwiftUI

struct NoteEditorWindowContent: View {
    @Bindable var note: Note
    @Environment(\.modelContext) private var context
    @State private var saveTimer: Timer?
    
    var body: some View {
        VStack(spacing: 0) {
            // 标题栏区域（在 fullSizeContentView 下手动布局）
            HStack(spacing: 12) {
                // 科目标签
                Picker("", selection: $note.subject) {
                    Text("数学").tag("math")
                    Text("英语").tag("英语")
                    Text("408").tag("408")
                    Text("政治").tag("政治")
                    Text("其他").tag("other")
                }
                .pickerStyle(.menu)
                .fixedSize()
                .labelsHidden()
                
                // 章节
                TextField("章节（可选）", text: Binding(
                    get: { note.chapter ?? "" },
                    set: { note.chapter = $0.isEmpty ? nil : $0 }
                ))
                .textFieldStyle(.plain)
                .font(.system(size: 12))
                .foregroundStyle(.secondary)
                
                Spacer()
                
                // 最后保存时间
                if let saved = note.updatedAt {
                    Text("已保存 \(saved.formatted(.relative(presentation: .named)))")
                        .font(.system(size: 11))
                        .foregroundStyle(.quaternary)
                }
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
        // 窗口标题跟随笔记标题
        .onChange(of: note.title) { newTitle in
            NSApplication.shared.keyWindow?.title = newTitle.isEmpty ? "新笔记" : newTitle
        }
    }
    
    func autoSave() {
        saveTimer?.invalidate()
        saveTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { _ in
            try? context.save()
        }
    }
}
```

#### 修改 `Views/Notes/NotesView.swift` — 点击笔记时打开独立窗口

```swift
struct NotesView: View {
    @Environment(\.modelContext) private var context
    @Query private var notes: [Note]
    
    var body: some View {
        // 主界面：只保留左侧列表，不需要 detail 列
        // 改为两栏：sidebar（列表）+ 空的 detail 占位
        NavigationSplitView {
            notesList
                .navigationSplitViewColumnWidth(min: 220, ideal: 260, max: 320)
        } detail: {
            // detail 列：显示空状态提示（不再嵌入编辑器）
            VStack(spacing: 16) {
                Image(systemName: "note.text")
                    .font(.system(size: 40, weight: .ultraLight))
                    .foregroundStyle(.quaternary)
                Text("选择笔记在独立窗口中编辑")
                    .font(.system(size: 14))
                    .foregroundStyle(.tertiary)
                Text("支持多窗口同时编辑多篇笔记")
                    .font(.system(size: 12))
                    .foregroundStyle(.quaternary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .ignoresSafeArea(.all)
        }
        .navigationSplitViewStyle(.balanced)
    }
    
    var notesList: some View {
        VStack(spacing: 0) {
            // 搜索框
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass").font(.system(size: 12)).foregroundStyle(.tertiary)
                TextField("搜索笔记...", text: $searchText).font(.system(size: 13)).textFieldStyle(.plain)
            }
            .padding(.horizontal, 12).padding(.vertical, 8)
            .background(Color.primary.opacity(0.06), in: RoundedRectangle(cornerRadius: 8))
            .padding(.horizontal, 12).padding(.top, 10).padding(.bottom, 6)
            
            // 科目筛选 Chip
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(["全部","数学","英语","408","政治"], id: \.self) { tag in
                        FilterChip(label: tag, isSelected: selectedSubject == tag) {
                            selectedSubject = tag
                        }
                    }
                }
                .padding(.horizontal, 12)
            }
            .padding(.bottom, 8)
            
            Divider()
            
            // 笔记列表（点击 → 打开独立窗口）
            List(filteredNotes) { note in
                NoteListRow(note: note)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        NoteWindowManager.shared.open(note: note, modelContext: context)
                    }
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 2, leading: 8, bottom: 2, trailing: 8))
            }
            .listStyle(.plain)
            
            Divider()
            
            // 底部新建按钮
            Button {
                let newNote = Note(title: "", subject: "408")
                context.insert(newNote)
                try? context.save()
                // 新建后立刻打开编辑窗口
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    NoteWindowManager.shared.open(note: newNote, modelContext: context)
                }
            } label: {
                Label("新建笔记", systemImage: "square.and.pencil")
                    .font(.system(size: 13))
                    .foregroundStyle(.accent)
            }
            .buttonStyle(.plain)
            .padding(.vertical, 12)
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    let newNote = Note(title: "", subject: "408")
                    context.insert(newNote)
                    try? context.save()
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        NoteWindowManager.shared.open(note: newNote, modelContext: context)
                    }
                } label: {
                    Image(systemName: "square.and.pencil")
                }
            }
        }
    }
    
    @State private var searchText = ""
    @State private var selectedSubject = "全部"
    
    var filteredNotes: [Note] {
        notes.filter { note in
            let matchSubject = selectedSubject == "全部" || note.subject == selectedSubject
            let matchSearch = searchText.isEmpty || note.title.localizedCaseInsensitiveContains(searchText)
            return matchSubject && matchSearch
        }
        .sorted { $0.updatedAt ?? .distantPast > $1.updatedAt ?? .distantPast }
    }
}
```

---

## 问题 2：自定义内容页 → detail 列宽度自适应，不被左侧 List 遮挡

### 原因分析
`NavigationSplitView` 在三栏模式下，中间列（分区 List）和 detail 列竞争宽度，
当窗口不够宽时 detail 列会被压缩，`LabeledContent` / `ConfigRow` 的内容被截断。

### 最优解：把 CustomizeView 改为两栏，分区导航放进 detail 的 sidebar

```swift
// 方案：不用三栏，改为主窗口 detail 内嵌 HSplitView
// 这样 CustomizeView 完全在 detail 列里，不受主 NavigationSplitView 影响

struct CustomizeView: View {
    @State private var selectedSection = 0
    
    var body: some View {
        // 不嵌套 NavigationSplitView，改用 HSplitView 在 detail 列内部分割
        HSplitView {
            // 左：分区选择（固定宽度）
            sectionList
                .frame(minWidth: 160, idealWidth: 180, maxWidth: 200)
            
            // 右：编辑表单（自动占满剩余空间）
            VStack(spacing: 0) {
                editorArea
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                Divider()
                bottomBar
            }
            .frame(minWidth: 400)  // 保证编辑区最小宽度
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea(.all)
    }
    
    var sectionList: some View {
        List(selection: $selectedSection) {
            Group {
                Label("个人信息",   systemImage: "person.fill").tag(0)
                Label("目标院校",   systemImage: "building.columns.fill").tag(1)
                Label("考试科目",   systemImage: "list.bullet.clipboard.fill").tag(2)
                Label("备考时间线", systemImage: "calendar").tag(3)
                Label("AI 助手",   systemImage: "sparkles").tag(4)
                Label("快捷提问",   systemImage: "bolt.fill").tag(5)
            }
            .listRowInsets(EdgeInsets(top: 0, leading: 8, bottom: 0, trailing: 8))
        }
        .listStyle(.sidebar)
        .background(.background.secondary)
        .environment(\.defaultMinListRowHeight, 36)
    }
    
    @ViewBuilder
    var editorArea: some View {
        switch selectedSection {
        case 0: UserConfigEditor(config: $editingConfig.user)
        case 1: SchoolConfigEditor(config: $editingConfig.school)
        case 2: SubjectsConfigEditor(config: $editingConfig.subjects)
        case 3: TimelineConfigEditor(phases: $editingConfig.timeline)
        case 4: AssistantConfigEditor(config: $editingConfig.assistant)
        case 5: QuickPromptsEditor(prompts: $editingConfig.quickPrompts)
        default: EmptyView()
        }
    }
    
    // ... bottomBar、editingConfig 等保持不变
}
```

### ConfigRow 改为自适应宽度

让标签和值根据可用宽度自动分配，不再固定 label 宽度：

```swift
struct ConfigRow<Content: View>: View {
    let label: String
    let hint: String?      // 灰色占位提示（可选）
    @ViewBuilder let content: () -> Content
    
    init(label: String, hint: String? = nil, @ViewBuilder content: () -> Content) {
        self.label = label
        self.hint = hint
        self.content = content
    }
    
    var body: some View {
        HStack(spacing: 0) {
            // 标签（占40%宽度）
            Text(label)
                .font(.system(size: 13))
                .foregroundStyle(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            // 内容（占60%宽度，右对齐）
            content()
                .font(.system(size: 13))
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .multilineTextAlignment(.trailing)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 9)
        .frame(minHeight: 36)
    }
}
```

### TextField 去掉右侧截断

在所有 ConfigRow 的 TextField 上加 `.truncationMode(.head)` 防止内容被截断显示：

```swift
ConfigRow(label: "当前院校") {
    TextField("", text: $config.currentSchool)
        .textFieldStyle(.plain)
        .multilineTextAlignment(.trailing)
        .truncationMode(.head)  // 从左侧截断，优先显示最右侧内容
}
```

---

## 检查清单

**笔记编辑器：**
- [ ] 点击笔记列表项 → 在新 NSWindow 打开编辑器
- [ ] 点击「新建笔记」→ 创建后立即打开编辑窗口
- [ ] 多次点击同一笔记 → 激活已有窗口，不重复创建
- [ ] 可以同时打开多个笔记窗口
- [ ] 关闭编辑窗口 → 主窗口列表正常显示（已保存）
- [ ] 主窗口 detail 列显示「选择笔记在独立窗口中编辑」提示

**自定义内容页：**
- [ ] HSplitView 替代嵌套 NavigationSplitView
- [ ] 分区列表固定 180pt 宽，不被主侧边栏影响
- [ ] 编辑表单最小宽度 400pt，内容不被截断
- [ ] ConfigRow 标签和值各占 50% 宽度，自适应
- [ ] 窗口缩小时 HSplitView 可以拖动调整分割比例
