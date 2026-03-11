# AI 助手界面精细打磨
# 根据用户选择，定向修改以下功能
# Claude Code 执行指令

---

## 修改清单（按文件组织）

---

## 文件 1：`Views/Assistant/AssistantView.swift` — 对话列表

### 改动 A：顶部固定「新建对话」按钮

把现有搜索栏上方区域改为：

```swift
var sidebarPanel: some View {
    VStack(spacing: 0) {
        
        // ── 顶部：新建对话按钮（固定，不随列表滚动）
        Button(action: createSession) {
            HStack(spacing: 8) {
                Image(systemName: "square.and.pencil")
                    .font(.system(size: 13))
                Text("新建对话")
                    .font(.system(size: 13, weight: .medium))
                Spacer()
                // 快捷键提示
                Text("⌘N")
                    .font(.system(size: 10))
                    .foregroundStyle(.quaternary)
                    .padding(.horizontal, 5)
                    .padding(.vertical, 2)
                    .background(Color.primary.opacity(0.07), in: RoundedRectangle(cornerRadius: 4))
            }
            .foregroundStyle(.primary)
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
            )
            .padding(.horizontal, 10)
            .padding(.top, 10)
            .padding(.bottom, 6)
        }
        .buttonStyle(.plain)
        .keyboardShortcut("n", modifiers: .command)
        
        // ── 搜索框
        HStack(spacing: 6) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 11))
                .foregroundStyle(.tertiary)
            TextField("搜索对话", text: $searchText)
                .font(.system(size: 12))
                .textFieldStyle(.plain)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .background(Color.primary.opacity(0.06), in: RoundedRectangle(cornerRadius: 8))
        .padding(.horizontal, 10)
        .padding(.bottom, 8)
        
        Divider()
        
        // ── 可滚动的对话列表
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // 置顶分组
                if !pinnedSessions.isEmpty {
                    SectionHeader(title: "置顶")
                    ForEach(pinnedSessions) { session in
                        SessionRow(...)
                    }
                    Divider().padding(.vertical, 2).padding(.horizontal, 10)
                }
                
                // 按时间分组的近期对话
                ForEach(groupedSessions, id: \.label) { group in
                    SectionHeader(title: group.label)
                    ForEach(group.sessions) { session in
                        SessionRow(
                            session: session,
                            isSelected: selectedSession?.id == session.id,
                            onSelect: { selectedSession = session },
                            onDelete: { deleteSession(session) }
                        )
                    }
                }
                
                if sessions.isEmpty {
                    VStack(spacing: 8) {
                        Image(systemName: "bubble.left.and.bubble.right")
                            .font(.system(size: 28, weight: .ultraLight))
                            .foregroundStyle(.quaternary)
                        Text("还没有对话")
                            .font(.system(size: 12))
                            .foregroundStyle(.tertiary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 40)
                }
            }
            .padding(.bottom, 8)
        }
        
        // 底部 Customize 栏（保持不变）
        ...
    }
}
```

### 改动 B：时间分组计算

```swift
var groupedSessions: [(label: String, sessions: [ChatSession])] {
    let cal = Calendar.current
    let now = Date()
    let todayStart = cal.startOfDay(for: now)
    let yesterdayStart = cal.date(byAdding: .day, value: -1, to: todayStart)!
    let sevenDaysAgo = cal.date(byAdding: .day, value: -7, to: todayStart)!
    let thirtyDaysAgo = cal.date(byAdding: .day, value: -30, to: todayStart)!
    
    // 过滤搜索
    let base = recentSessions.filter {
        searchText.isEmpty || $0.displayTitle.localizedCaseInsensitiveContains(searchText)
            || ($0.messages.last?.content.localizedCaseInsensitiveContains(searchText) ?? false)
    }
    
    let today     = base.filter { $0.updatedAt >= todayStart }
    let yesterday = base.filter { $0.updatedAt >= yesterdayStart && $0.updatedAt < todayStart }
    let week      = base.filter { $0.updatedAt >= sevenDaysAgo && $0.updatedAt < yesterdayStart }
    let month     = base.filter { $0.updatedAt >= thirtyDaysAgo && $0.updatedAt < sevenDaysAgo }
    let older     = base.filter { $0.updatedAt < thirtyDaysAgo }
    
    return [
        ("今天",     today),
        ("昨天",     yesterday),
        ("过去 7 天", week),
        ("过去 30 天", month),
        ("更早",     older),
    ].filter { !$0.sessions.isEmpty }
}
```

### 改动 C：SessionRow 加消息预览 + hover 操作菜单

```swift
struct SessionRow: View {
    @Bindable var session: ChatSession
    let isSelected: Bool
    let onSelect: () -> Void
    let onDelete: () -> Void
    
    @State private var isHovered = false
    @State private var isRenaming = false
    @State private var renameText = ""
    @Environment(\.modelContext) private var context
    
    var lastMessagePreview: String {
        guard let last = session.messages.last else { return "暂无消息" }
        let prefix = last.isUser ? "你：" : ""
        return prefix + String(last.content.prefix(45))
    }
    
    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 8) {
                // 图标
                Image(systemName: isSelected ? "bubble.left.fill" : "bubble.left")
                    .font(.system(size: 11))
                    .foregroundStyle(isSelected ? .accent : .tertiary)
                    .frame(width: 16)
                
                // 标题 + 预览
                VStack(alignment: .leading, spacing: 2) {
                    if isRenaming {
                        TextField("对话名称", text: $renameText)
                            .font(.system(size: 13))
                            .textFieldStyle(.plain)
                            .onSubmit {
                                session.title = renameText
                                try? context.save()
                                isRenaming = false
                            }
                            .onExitCommand { isRenaming = false }
                    } else {
                        Text(session.displayTitle)
                            .font(.system(size: 13))
                            .lineLimit(1)
                            .foregroundStyle(isSelected ? .primary : .primary)
                    }
                    
                    // 最后一条消息预览（主要改动）
                    Text(lastMessagePreview)
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }
                
                Spacer()
                
                // hover 或选中时显示 ... 菜单
                if isHovered || isSelected {
                    Menu {
                        Button {
                            renameText = session.displayTitle
                            isRenaming = true
                        } label: {
                            Label("重命名", systemImage: "pencil")
                        }
                        
                        Button {
                            withAnimation { session.isPinned.toggle() }
                            try? context.save()
                        } label: {
                            Label(
                                session.isPinned ? "取消置顶" : "置顶",
                                systemImage: session.isPinned ? "pin.slash" : "pin.fill"
                            )
                        }
                        
                        Divider()
                        
                        Button(role: .destructive, action: onDelete) {
                            Label("删除对话", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .font(.system(size: 11))
                            .foregroundStyle(.secondary)
                            .frame(width: 22, height: 22)
                            .background(
                                isSelected
                                    ? Color.primary.opacity(0.1)
                                    : Color.primary.opacity(0.07),
                                in: RoundedRectangle(cornerRadius: 5)
                            )
                    }
                    .menuStyle(.borderlessButton)
                    .fixedSize()
                    .transition(.opacity.combined(with: .scale(scale: 0.8)))
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(
                isSelected
                    ? Color.primary.opacity(0.10)
                    : (isHovered ? Color.primary.opacity(0.05) : .clear),
                in: RoundedRectangle(cornerRadius: 8)
            )
            .padding(.horizontal, 6)
        }
        .buttonStyle(.plain)
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.12)) { isHovered = hovering }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: isSelected)
    }
}
```

---

## 文件 2：`Views/Assistant/ChatDetailView.swift` — 输入区

### 改动 D：去掉输入框蓝色 focus ring

在 `TextEditor` 外层容器改为：

```swift
ZStack(alignment: .topLeading) {
    // 占位文字
    if inputText.isEmpty {
        Text("发送消息给 AI 助手…")
            .font(.system(size: 14))
            .foregroundStyle(.tertiary)
            .padding(.top, 10)
            .padding(.leading, 4)
            .allowsHitTesting(false)  // 不拦截点击
    }
    
    TextEditor(text: $inputText)
        .font(.system(size: 14))
        .scrollContentBackground(.hidden)
        .background(.clear)
        .frame(minHeight: 40, maxHeight: 200)
        .focused($inputFocused)
        // 关键：禁用系统默认 focus ring
        .focusEffectDisabled()
}
// 外层容器：自定义焦点样式
.padding(.horizontal, 12)
.padding(.vertical, 8)
.background(
    RoundedRectangle(cornerRadius: 12, style: .continuous)
        .fill(Color.primary.opacity(inputFocused ? 0.06 : 0.04))
)
.overlay(
    RoundedRectangle(cornerRadius: 12, style: .continuous)
        .strokeBorder(
            inputFocused
                ? Color.primary.opacity(0.18)
                : Color.primary.opacity(0.08),
            lineWidth: inputFocused ? 0.8 : 0.5
        )
)
.animation(.easeInOut(duration: 0.18), value: inputFocused)
```

### 改动 E：附件按钮改为下拉菜单（文件/图片/截图）

```swift
// 把原来的 FileAttachMenu 组件改为：
struct FileAttachMenu: View {
    let onFileSelected: (URL) -> Void
    let onScreenshot: () -> Void      // 新增截图功能
    
    @State private var showingFilePicker = false
    @State private var showingImagePicker = false
    @State private var isHovered = false
    
    var body: some View {
        Menu {
            // 上传文件
            Button {
                showingFilePicker = true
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
                showingImagePicker = true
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
        .fileImporter(
            isPresented: $showingFilePicker,
            allowedContentTypes: [.item],
            allowsMultipleSelection: true
        ) { result in
            if case .success(let urls) = result {
                urls.forEach { onFileSelected($0) }
            }
        }
        .fileImporter(
            isPresented: $showingImagePicker,
            allowedContentTypes: [.image],
            allowsMultipleSelection: true
        ) { result in
            if case .success(let urls) = result {
                urls.forEach { onFileSelected($0) }
            }
        }
    }
}

// 在 ChatDetailView 里，调用时加截图处理：
FileAttachMenu(
    onFileSelected: { url in handleFileAttachment(url: url) },
    onScreenshot: { takeScreenshot() }
)

// 截图实现：
func takeScreenshot() {
    // 调用系统截图工具（交互式区域截图）
    let task = Process()
    task.launchPath = "/usr/sbin/screencapture"
    task.arguments = ["-i", "-c"]  // -i 交互式, -c 复制到剪贴板
    task.launch()
    task.waitUntilExit()
    
    // 从剪贴板读取截图
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
        if let image = NSPasteboard.general.readObjects(forClasses: [NSImage.self]) as? [NSImage],
           let screenshot = image.first,
           let tiffData = screenshot.tiffRepresentation {
            attachedFiles.append((name: "截图_\(Date().formatted(.dateTime.hour().minute().second())).png",
                                   data: tiffData))
        }
    }
}
```

### 改动 F：发送按钮渐变色动画

```swift
// 替换原来的发送按钮：
var sendButton: some View {
    Button(action: isLoading ? stopGeneration : sendMessage) {
        ZStack {
            Circle()
                .fill(
                    inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                        ? Color.primary.opacity(0.12)
                        : LinearGradient(
                            stops: [
                                .init(color: Color.accent, location: 0),
                                .init(color: Color(red: 0.1, green: 0.4, blue: 1.0), location: 1),
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                )
                .frame(width: 32, height: 32)
                .shadow(
                    color: inputText.isEmpty ? .clear : Color.accent.opacity(0.35),
                    radius: 8, y: 3
                )
            
            if isLoading {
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
    .disabled(!isLoading && inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
    .scaleEffect(inputText.isEmpty ? 0.92 : 1.0)
    .animation(.spring(response: 0.35, dampingFraction: 0.65), value: inputText.isEmpty)
    .animation(.spring(response: 0.2), value: isLoading)
}
```

### 改动 G：底部状态栏重设计

```swift
// 替换现有底部 HStack：
var statusBar: some View {
    HStack(spacing: 0) {
        // 左侧：模型选择器
        Menu {
            Button("glm-4-flash  免费") { currentModel = "glm-4-flash" }
            Button("glm-4-air") { currentModel = "glm-4-air" }
            Divider()
            Button("glm-4-plus  付费") { currentModel = "glm-4-plus" }
        } label: {
            HStack(spacing: 4) {
                // 状态指示点
                Circle()
                    .fill(Color.accentGreen)
                    .frame(width: 5, height: 5)
                Text(currentModel)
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
            if inputFocused && !inputText.isEmpty {
                // 字数
                Text("\(inputText.count)")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundStyle(.quaternary)
                    .transition(.opacity)
            }
            
            if inputFocused {
                // 快捷键提示
                HStack(spacing: 6) {
                    StatusKeyHint(key: "⌘↩", desc: "发送")
                    StatusKeyHint(key: "⇧↩", desc: "换行")
                }
                .transition(.opacity.combined(with: .move(edge: .trailing)))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: inputFocused)
    }
    .padding(.horizontal, 14)
    .padding(.bottom, 10)
    .padding(.top, 2)
}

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
```

---

## 文件 3：`Views/Assistant/MessageBubble.swift` — LaTeX 数学公式

### 改动 H：数学公式渲染

macOS SwiftUI 原生不支持 LaTeX，用 `WKWebView` 渲染 MathJax：

```swift
// 新建 Views/Assistant/MathJaxWebView.swift

import SwiftUI
import WebKit

struct MathJaxView: NSViewRepresentable {
    let latex: String
    let isDisplay: Bool    // true = 块级公式，false = 行内公式
    
    func makeNSView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.setValue(false, forKey: "drawsBackground")
        loadMath(in: webView)
        return webView
    }
    
    func updateNSView(_ webView: WKWebView, context: Context) {
        loadMath(in: webView)
    }
    
    private func loadMath(in webView: WKWebView) {
        let displayStyle = isDisplay ? "block" : "inline"
        let delimiter = isDisplay ? "$$" : "$"
        
        let html = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <script src="https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-svg.js"></script>
        <style>
          body {
            margin: 0; padding: 0;
            background: transparent;
            font-size: 14px;
            color: \(NSColor.labelColor.hexString);
            display: \(displayStyle);
          }
          svg { max-width: 100%; }
        </style>
        </head>
        <body>
        \(delimiter)\(latex)\(delimiter)
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: nil)
    }
}

extension NSColor {
    var hexString: String {
        guard let rgb = usingColorSpace(.deviceRGB) else { return "#ffffff" }
        return String(format: "#%02X%02X%02X",
                      Int(rgb.redComponent * 255),
                      Int(rgb.greenComponent * 255),
                      Int(rgb.blueComponent * 255))
    }
}
```

在 `MarkdownTextView` 的 `parseContent` 函数里，新增 LaTeX 解析：

```swift
// 新增 ContentPart 类型
enum PartType {
    case text
    case code(language: String)
    case latexBlock     // $$ ... $$ 块级公式
    case latexInline    // $ ... $ 行内公式
}

struct ContentPart {
    let text: String
    let type: PartType
}

// 解析顺序：先处理 $$...$$ 块级公式，再处理 ```...``` 代码块，最后处理 $...$ 行内公式
func parseContent(_ text: String) -> [ContentPart] {
    var parts: [ContentPart] = []
    
    // 正则：块级公式 $$...$$
    let blockLatexPattern = "\\$\\$([\\s\\S]+?)\\$\\$"
    // 正则：代码块 ```...```
    let codePattern = "```(\\w*)\\n([\\s\\S]*?)```"
    // 正则：行内公式 $...$（不跨行）
    let inlineLatexPattern = "\\$([^\\$\\n]+?)\\$"
    
    // ... 按位置顺序解析并分割，生成 ContentPart 数组
    // （完整实现需按 range 位置排序，逐段处理）
}

// 渲染时加入 LaTeX 部分：
ForEach(parts.indices, id: \.self) { i in
    let part = parts[i]
    switch part.type {
    case .latexBlock:
        MathJaxView(latex: part.text, isDisplay: true)
            .frame(height: 60)   // 块级公式固定高度
            .frame(maxWidth: .infinity)
    case .latexInline:
        // 行内公式嵌入文字流
        MathJaxView(latex: part.text, isDisplay: false)
            .frame(height: 24)
    case .code(let lang):
        // 原有代码块渲染
        CodeBlockView(code: part.text, language: lang)
    case .text:
        // 原有 Markdown 文本渲染
        Text(try! AttributedString(markdown: part.text, ...))
    }
}
```

**注意：** MathJax 需要网络加载 CDN。如果要离线支持，需要把 MathJax 文件打包进 App Bundle（约 2MB）。考研数学题场景建议用在线 CDN，备考时有网络。

---

## 编译检查清单

- [ ] 对话列表：顶部固定「新建对话」按钮显示，⌘N 快捷键生效
- [ ] 对话列表：按今天/昨天/过去7天/过去30天/更早分组
- [ ] 对话列表：hover 时显示 `...` 菜单按钮
- [ ] `...` 菜单：重命名进入内联编辑状态，Enter 确认，Esc 取消
- [ ] `...` 菜单：置顶/取消置顶正常工作，置顶后移到置顶分组
- [ ] `...` 菜单：删除正常工作
- [ ] 对话列表：每行显示最后一条消息预览（"你：xxx" 或 "AI: xxx"）
- [ ] 输入框：聚焦时无蓝色系统 focus ring，显示自定义细边框
- [ ] 附件按钮：点击展开下拉菜单（文件/图片/截图三个选项）
- [ ] 截图选项：调用系统截图工具，完成后附件出现在芯片栏
- [ ] 发送按钮：有内容时显示蓝色渐变+阴影，无内容时灰色
- [ ] 发送按钮：从无内容→有内容有弹性缩放动画
- [ ] 底部状态栏：模型名称 + 绿点，点击弹出选择菜单
- [ ] 底部状态栏：聚焦时显示字数和快捷键提示，失焦时隐藏
- [ ] LaTeX 公式：$...$ 行内公式正常渲染
- [ ] LaTeX 公式：$$...$$ 块级公式正常渲染（居中显示）

---

*在现有文件基础上修改，不替换整个视图*
