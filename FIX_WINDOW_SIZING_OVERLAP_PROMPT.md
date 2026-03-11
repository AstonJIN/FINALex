# 修复窗口尺寸适配和遮挡问题
# Claude Code 执行指令

---

## 问题 1：主窗口笔记列表宽度不够 → 被左侧边栏遮挡

### 根本原因
`NavigationSplitView` 三栏时，sidebar（主侧边栏）+ content（笔记列表）+ detail 三列
总宽度超出窗口宽度，content 列被压缩或被 sidebar overlay 遮挡。

### 修复：`KaoyanKBApp.swift` 设置窗口最小宽度

```swift
WindowGroup {
    ContentView()
}
.windowStyle(.titleBar)
.windowToolbarStyle(.unified(showsTitle: true))
// ↓ 设置合理的默认和最小窗口尺寸
.defaultSize(width: 1100, height: 700)
.windowResizability(.contentMinSize)
```

同时在 `ContentView.swift` 最外层加：
```swift
ContentView()
    .frame(minWidth: 900, minHeight: 560)  // 强制最小尺寸，防止列被压缩
```

---

## 问题 2：独立笔记编辑窗口 — 工具栏被 traffic light 遮挡

### 根本原因
使用了 `.fullSizeContentView` 样式，内容从窗口顶部 (0,0) 开始渲染，
但 traffic light 按钮（红黄绿，约占左侧 80pt）没有被自动避让。
工具栏 HStack 从 x=0 开始，被三个控制按钮压住。

### 修复方案

**方案 A（推荐）：不用 fullSizeContentView，用标准 titleBar**

在 `NoteWindowManager.swift` 的窗口创建处修改：

```swift
let window = NSWindow(
    contentRect: NSRect(x: 0, y: 0, width: 820, height: 640),
    styleMask: [
        .titled,
        .closable,
        .miniaturizable,
        .resizable,
        // ↓ 删掉 .fullSizeContentView
        // .fullSizeContentView  ← 移除这行
    ],
    backing: .buffered,
    defer: false
)
window.titleVisibility = .visible      // 显示标题
window.titlebarAppearsTransparent = false
window.title = note.title.isEmpty ? "新笔记" : note.title
```

这样系统自动在 titlebar 区域预留空间，内容从 titlebar 下方开始，traffic light 不会遮挡任何内容。

**方案 B：保留 fullSizeContentView，用 safeAreaInsets 避让**

如果你想保留全尺寸效果（工具栏延伸到 titlebar 区域），在 `NoteEditorWindowContent` 里：

```swift
var body: some View {
    VStack(spacing: 0) {
        // 工具栏（需要避让 traffic light）
        HStack(spacing: 12) {
            Picker(...) // 科目选择
            ...
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
        .background(.bar)
        // ↓ 关键：顶部安全区域补偿，避开 traffic light
        .padding(.top, 28)  // traffic light 区域高度约 28pt
    }
    // ↓ 让 SwiftUI 自动处理安全区域
    .ignoresSafeArea(edges: .top)
}
```

**方案 C（最干净）：把 FormatToolbar 移入系统 toolbar**

```swift
// 在 NoteEditorWindowContent 里，把工具栏改为系统 toolbar
var body: some View {
    VStack(spacing: 0) {
        // 标题
        TextField("笔记标题", text: $note.title)
            .font(.system(size: 22, weight: .bold))
            .textFieldStyle(.plain)
            .padding(.horizontal, 24)
            .padding(.top, 20)
            .padding(.bottom, 8)
        
        // 正文
        RichTextEditor(note: note)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, 16)
    }
    // ↓ FormatToolbar 放进系统 toolbar，自动在 titlebar 区域显示，不遮挡
    .toolbar {
        ToolbarItemGroup(placement: .principal) {
            // 科目 Picker
            Picker("", selection: $note.subject) {
                Text("数学").tag("math")
                Text("英语").tag("英语")
                Text("408").tag("408")
                Text("政治").tag("政治")
            }
            .pickerStyle(.menu)
            .fixedSize()
            .labelsHidden()
            
            TextField("章节（可选）", text: $chapterBinding)
                .textFieldStyle(.roundedBorder)
                .frame(width: 120)
        }
        
        ToolbarItemGroup(placement: .secondaryAction) {
            // 粗体/斜体/下划线
            Button { toggleBold() } label: {
                Image(systemName: "bold")
            }
            .keyboardShortcut("b")
            
            Button { toggleItalic() } label: {
                Image(systemName: "italic")
            }
            .keyboardShortcut("i")
            
            Button { toggleUnderline() } label: {
                Image(systemName: "underline")
            }
            .keyboardShortcut("u")
        }
        
        ToolbarItem(placement: .primaryAction) {
            // 保存状态
            Text(savedStatusText)
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
        }
    }
    // ↓ 标准 toolbar 样式（不需要 fullSizeContentView）
    .frame(minWidth: 520, minHeight: 400)
}
```

**推荐使用方案 A**，最简单可靠，系统自动处理所有间距。

---

## 问题 3：自定义窗口大小时内容被遮挡的通用修复

在所有 `NavigationSplitView` 上统一加以下约束，防止列宽在小窗口下崩溃：

### `ContentView.swift`（主 NavigationSplitView）

```swift
NavigationSplitView(columnVisibility: $columnVisibility) {
    SidebarView()
        .navigationSplitViewColumnWidth(min: 180, ideal: 210, max: 240)
} detail: {
    DetailRouter(selection: $selection)
        .ignoresSafeArea(.all)
}
.navigationSplitViewStyle(.balanced)
// ↓ 整体最小宽度
.frame(minWidth: 900, minHeight: 560)
```

### `Views/Notes/NotesView.swift`（笔记两栏）

```swift
NavigationSplitView {
    notesList
        // ↓ 笔记列表列固定宽度范围，防止被挤压到 0
        .navigationSplitViewColumnWidth(min: 240, ideal: 280, max: 340)
} detail: {
    noteDetailPlaceholder
        .ignoresSafeArea(.all)
}
.navigationSplitViewStyle(.balanced)
```

### `Views/Assistant/AssistantView.swift`（AI 助手两栏）

```swift
NavigationSplitView {
    sidebarPanel
        .navigationSplitViewColumnWidth(min: 200, ideal: 230, max: 260)
} detail: {
    chatDetailArea
        .ignoresSafeArea(.all)
}
.navigationSplitViewStyle(.balanced)
```

---

## 问题 4：独立窗口最小尺寸保护

在 `NoteWindowManager.swift` 设置 minSize：

```swift
window.minSize = NSSize(width: 600, height: 480)
// ↓ 同时设置初始大小（居中显示）
window.setContentSize(NSSize(width: 820, height: 640))
window.center()
```

---

## 快速验证步骤

1. 把主窗口拖到最小（约 900pt 宽）→ 笔记列和 detail 区仍然可见
2. 把主窗口拖到最小 → AI 助手对话列表和聊天区仍然可见
3. 打开笔记独立窗口 → 工具栏第一个元素（科目 Picker）左边缘与 traffic light 右边缘有间距
4. 把笔记独立窗口缩小到 600pt → 内容不溢出
5. 笔记独立窗口拉很宽 → 内容居中或撑满，不变形

---

## 编译检查清单

- [ ] `KaoyanKBApp` 加 `.defaultSize(width: 1100, height: 700)`
- [ ] `ContentView` 加 `.frame(minWidth: 900, minHeight: 560)`
- [ ] `NoteWindowManager` 删除 `.fullSizeContentView`（或用方案 B/C 处理避让）
- [ ] `NoteWindowManager` 设置 `window.minSize = NSSize(width: 600, height: 480)`
- [ ] `NotesView` 的 `NavigationSplitView` 加 `navigationSplitViewColumnWidth(min: 240, ...)`
- [ ] `AssistantView` 的 `NavigationSplitView` 加 `navigationSplitViewColumnWidth(min: 200, ...)`
- [ ] 所有 `NavigationSplitView` 都有 `.navigationSplitViewStyle(.balanced)`
