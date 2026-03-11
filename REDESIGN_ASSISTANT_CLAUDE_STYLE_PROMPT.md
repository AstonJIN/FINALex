# AI 助手：全面重设计
# 对标 Claude 客户端 UI，融入 Apple Liquid Glass 美学
# Claude Code 执行指令

---

## 设计目标

参照 Claude.ai 客户端的布局和交互，
在 macOS Liquid Glass 设计语言下重建整个 AI 助手区域。

**核心变化：**
- 左侧对话列表 → 更像 Claude 的 Recents 面板
- 中间对话区 → 消息气泡升级，支持 Markdown + 代码高亮 + Artifacts
- 底部输入区 → 完整重设计，支持文件上传、多行输入、模型选择
- 新增：Projects 分组、Artifacts 侧边展示、Customize 设置

---

## 第一步：数据模型扩展

### 更新 `Models/ChatSession.swift`

```swift
@Model
class ChatSession {
    var id: UUID
    var title: String
    var projectID: UUID?         // 所属 Project（nil = 无分组）
    var createdAt: Date
    var updatedAt: Date
    var messages: [ChatMessage]
    var isPinned: Bool           // 置顶
    
    // 自动从第一条用户消息生成标题
    var displayTitle: String {
        title.isEmpty ? "新对话" : title
    }
    
    init(title: String = "") {
        self.id = UUID()
        self.title = title
        self.projectID = nil
        self.isPinned = false
        self.createdAt = Date()
        self.updatedAt = Date()
        self.messages = []
    }
}
```

### 更新 `Models/ChatMessage.swift`

```swift
@Model
class ChatMessage {
    var id: UUID
    var role: String             // "user" / "assistant" / "system"
    var content: String          // 纯文本 + Markdown
    var attachments: [String]    // 附件文件名列表（用于显示）
    var attachmentData: [Data]   // 附件实际数据（图片/文件）
    var createdAt: Date
    var isStreaming: Bool         // 是否正在流式输出
    var artifactContent: String? // 如果包含代码块或可预览内容
    var artifactType: String?    // "code" / "markdown" / "html"
    var session: ChatSession?
    
    init(role: String, content: String) {
        self.id = UUID()
        self.role = role
        self.content = content
        self.attachments = []
        self.attachmentData = []
        self.createdAt = Date()
        self.isStreaming = false
        self.artifactContent = nil
        self.artifactType = nil
    }
    
    var isUser: Bool { role == "user" }
    var isAssistant: Bool { role == "assistant" }
}
```

### 新建 `Models/ChatProject.swift`

```swift
@Model
class ChatProject {
    var id: UUID
    var name: String
    var systemPrompt: String     // Project 级别的 system prompt
    var color: String            // 项目颜色标识
    var createdAt: Date
    
    init(name: String, systemPrompt: String = "", color: String = "blue") {
        self.id = UUID()
        self.name = name
        self.systemPrompt = systemPrompt
        self.color = color
        self.createdAt = Date()
    }
    
    // 预置考研项目
    static let kaoyanProject = ChatProject(
        name: "考研备考",
        systemPrompt: """
你是一位专业的考研辅导助手，帮助备考华东师范大学085404计算机技术专硕。
初试科目：政治101、英语二204、数学二302、408计算机联考。
目标分数：370分以上（政70+英75+数120+408 105+）。
可以回答：数学推导、408知识点、英语写作、政治分析、复试准备、备考规划。
回答风格：专业、有条理，数学/算法题给出完整推导步骤。
""",
        color: "blue"
    )
}
```

在 `KaoyanKBApp.swift` modelContainer 加入 `ChatProject.self`。

---

## 第二步：主 AI 助手视图（完整重写）

### 重写 `Views/Assistant/AssistantView.swift`

```swift
import SwiftUI
import SwiftData

struct AssistantView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \ChatSession.updatedAt, order: .reverse) private var sessions: [ChatSession]
    @Query private var projects: [ChatProject]
    
    @State private var selectedSession: ChatSession?
    @State private var searchText = ""
    @State private var showingCustomize = false
    
    // 分组：置顶 + Projects + 近期（仿 Claude Recents）
    var pinnedSessions: [ChatSession] { sessions.filter { $0.isPinned } }
    var recentSessions: [ChatSession] {
        sessions.filter { !$0.isPinned && $0.projectID == nil }
    }
    
    var body: some View {
        NavigationSplitView {
            sidebarPanel
                .navigationSplitViewColumnWidth(min: 220, ideal: 240, max: 260)
        } detail: {
            if let session = selectedSession {
                ChatDetailView(
                    session: session,
                    onNewChat: createSession
                )
                .id(session.id)
                .ignoresSafeArea(.all)
            } else {
                WelcomeView(onNewChat: createSession)
                    .ignoresSafeArea(.all)
            }
        }
        .navigationSplitViewStyle(.balanced)
        .sheet(isPresented: $showingCustomize) {
            CustomizeSheet()
        }
    }
    
    // ── 左侧面板（仿 Claude 侧边栏）
    var sidebarPanel: some View {
        VStack(spacing: 0) {
            // 顶部操作栏
            HStack(spacing: 8) {
                // 搜索
                HStack(spacing: 6) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                    TextField("搜索", text: $searchText)
                        .font(.system(size: 13))
                        .textFieldStyle(.plain)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 7)
                .background(Color.primary.opacity(0.07), in: RoundedRectangle(cornerRadius: 8))
                .frame(maxWidth: .infinity)
                
                // 新建对话按钮
                Button(action: createSession) {
                    Image(systemName: "square.and.pencil")
                        .font(.system(size: 14))
                        .foregroundStyle(.primary)
                }
                .buttonStyle(.plain)
                .padding(7)
                .background(Color.primary.opacity(0.07), in: RoundedRectangle(cornerRadius: 8))
                .help("新建对话 ⌘N")
                .keyboardShortcut("n", modifiers: .command)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    
                    // ── Projects 分组（仿 Claude Projects）
                    if !projects.isEmpty {
                        SectionHeader(title: "Projects")
                        ForEach(projects) { project in
                            ProjectRow(project: project, sessions: sessions.filter {
                                $0.projectID == project.id
                            }) { session in
                                selectedSession = session
                            }
                        }
                        Divider().padding(.vertical, 4)
                    }
                    
                    // ── 置顶
                    if !pinnedSessions.isEmpty {
                        SectionHeader(title: "置顶")
                        ForEach(pinnedSessions) { session in
                            SessionRow(session: session,
                                       isSelected: selectedSession?.id == session.id) {
                                selectedSession = session
                            } onDelete: {
                                deleteSession(session)
                            }
                        }
                        Divider().padding(.vertical, 4)
                    }
                    
                    // ── 近期对话（仿 Recents）
                    SectionHeader(title: "近期对话")
                    
                    let filtered = recentSessions.filter {
                        searchText.isEmpty || $0.displayTitle.localizedCaseInsensitiveContains(searchText)
                    }
                    
                    if filtered.isEmpty {
                        Text(searchText.isEmpty ? "暂无对话" : "没有找到「\(searchText)」")
                            .font(.system(size: 12))
                            .foregroundStyle(.tertiary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                    } else {
                        ForEach(filtered) { session in
                            SessionRow(session: session,
                                       isSelected: selectedSession?.id == session.id) {
                                selectedSession = session
                            } onDelete: {
                                deleteSession(session)
                            }
                        }
                    }
                }
                .padding(.bottom, 8)
            }
            
            Divider()
            
            // 底部：Customize + 模型选择
            HStack(spacing: 8) {
                Button {
                    showingCustomize = true
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 12))
                        Text("自定义")
                            .font(.system(size: 12))
                    }
                    .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .padding(.vertical, 8)
                
                Spacer()
                
                // GLM 状态指示
                HStack(spacing: 4) {
                    Circle()
                        .fill(Color.accentGreen)
                        .frame(width: 6, height: 6)
                    Text("GLM")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.primary.opacity(0.06), in: Capsule())
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 8)
        }
        .background(.ultraThinMaterial)
    }
    
    func createSession() {
        let session = ChatSession(title: "")
        context.insert(session)
        try? context.save()
        selectedSession = session
    }
    
    func deleteSession(_ session: ChatSession) {
        if selectedSession?.id == session.id { selectedSession = nil }
        context.delete(session)
        try? context.save()
    }
}

// 分组标题（仿 Claude sidebar section header）
struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .font(.system(size: 10, weight: .semibold))
            .foregroundStyle(.tertiary)
            .tracking(1.2)
            .padding(.horizontal, 12)
            .padding(.top, 14)
            .padding(.bottom, 4)
    }
}

// 对话行
struct SessionRow: View {
    let session: ChatSession
    let isSelected: Bool
    let onSelect: () -> Void
    let onDelete: () -> Void
    
    @State private var isHovered = false
    
    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 8) {
                Image(systemName: "bubble.left")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .frame(width: 16)
                
                VStack(alignment: .leading, spacing: 1) {
                    Text(session.displayTitle)
                        .font(.system(size: 13))
                        .lineLimit(1)
                        .foregroundStyle(isSelected ? .primary : .primary)
                    Text(session.updatedAt.formatted(.relative(presentation: .named)))
                        .font(.system(size: 10))
                        .foregroundStyle(.tertiary)
                }
                
                Spacer()
                
                if isHovered || isSelected {
                    Button(role: .destructive) { onDelete() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 9))
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(
                isSelected
                    ? Color.primary.opacity(0.10)
                    : (isHovered ? Color.primary.opacity(0.05) : .clear),
                in: RoundedRectangle(cornerRadius: 8)
            )
            .padding(.horizontal, 4)
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .contextMenu {
            Button("置顶") { session.isPinned.toggle() }
            Divider()
            Button("删除", role: .destructive, action: onDelete)
        }
    }
}
```

---

## 第三步：对话详情视图（核心重设计）

### 重写 `Views/Assistant/ChatDetailView.swift`

```swift
import SwiftUI
import SwiftData

struct ChatDetailView: View {
    @Bindable var session: ChatSession
    var onNewChat: () -> Void
    
    @Environment(\.modelContext) private var context
    @StateObject private var glm = GLMService.shared
    
    @State private var inputText = ""
    @State private var isLoading = false
    @State private var attachedFiles: [(name: String, data: Data)] = []
    @State private var showingArtifact: ChatMessage? = nil
    @State private var isDroppingFiles = false
    @FocusState private var inputFocused: Bool
    
    var body: some View {
        ZStack {
            // 背景（深色模式下的渐变，浅色模式用系统背景）
            Color(nsColor: .windowBackgroundColor)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // ── 顶部 toolbar
                topBar
                
                Divider()
                
                // ── 消息区 + Artifact 侧边栏
                HStack(spacing: 0) {
                    // 消息列表
                    ScrollViewReader { proxy in
                        ScrollView {
                            LazyVStack(spacing: 0) {
                                if session.messages.isEmpty {
                                    inlineSuggestionsView
                                }
                                
                                ForEach(session.messages) { message in
                                    MessageBubble(
                                        message: message,
                                        onArtifactTap: { showingArtifact = message }
                                    )
                                    .id(message.id)
                                }
                                
                                if isLoading {
                                    ThinkingIndicator()
                                        .padding(.horizontal, 24)
                                        .padding(.vertical, 8)
                                }
                            }
                            .padding(.top, 16)
                            .padding(.bottom, 16)
                        }
                        .onChange(of: session.messages.count) {
                            if let last = session.messages.last {
                                withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                            }
                        }
                    }
                    
                    // Artifact 侧边栏（有内容时展开）
                    if let artifactMsg = showingArtifact,
                       let content = artifactMsg.artifactContent {
                        Divider()
                        ArtifactPanel(
                            content: content,
                            type: artifactMsg.artifactType ?? "code",
                            onClose: { showingArtifact = nil }
                        )
                        .frame(width: 480)
                        .transition(.move(edge: .trailing).combined(with: .opacity))
                    }
                }
                
                Divider()
                
                // ── 底部输入区（完全重设计）
                inputArea
            }
        }
        .onDrop(of: [.fileURL, .image], isTargeted: $isDroppingFiles) { providers in
            handleDrop(providers: providers)
            return true
        }
        .overlay {
            if isDroppingFiles {
                RoundedRectangle(cornerRadius: 0)
                    .strokeBorder(Color.accent, lineWidth: 2)
                    .background(Color.accent.opacity(0.03))
                    .overlay(
                        VStack(spacing: 10) {
                            Image(systemName: "arrow.down.circle.fill")
                                .font(.system(size: 40))
                                .foregroundStyle(.accent)
                            Text("松开以上传文件")
                                .font(.system(size: 15, weight: .medium))
                        }
                    )
            }
        }
    }
    
    // ── 顶部工具栏（仿 Claude 标题栏）
    var topBar: some View {
        HStack(spacing: 12) {
            // 对话标题（可编辑）
            TextField("新对话", text: $session.title)
                .font(.system(size: 15, weight: .medium))
                .textFieldStyle(.plain)
                .foregroundStyle(.primary)
                .onSubmit { try? context.save() }
            
            Spacer()
            
            // Artifacts 切换（有代码内容时高亮）
            if session.messages.contains(where: { $0.artifactContent != nil }) {
                Button {
                    withAnimation(.spring(response: 0.4)) {
                        showingArtifact = showingArtifact == nil
                            ? session.messages.last(where: { $0.artifactContent != nil })
                            : nil
                    }
                } label: {
                    Label("Artifacts", systemImage: "rectangle.righthalf.inset.filled")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(showingArtifact != nil ? .accent : .secondary)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(
                    showingArtifact != nil ? Color.accent.opacity(0.12) : Color.primary.opacity(0.06),
                    in: RoundedRectangle(cornerRadius: 7)
                )
            }
            
            // 分享/导出
            Button {
                exportChat()
            } label: {
                Image(systemName: "square.and.arrow.up")
                    .font(.system(size: 13))
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
            .help("导出对话")
            
            // 新建对话
            Button(action: onNewChat) {
                Image(systemName: "square.and.pencil")
                    .font(.system(size: 13))
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
            .help("新建对话 ⌘N")
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
    
    // ── 空状态快捷提问（仿 Claude 欢迎页）
    var inlineSuggestionsView: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 60)
            
            // 图标
            ZStack {
                Circle()
                    .fill(Color.accent.opacity(0.1))
                    .frame(width: 56, height: 56)
                Image(systemName: "sparkles")
                    .font(.system(size: 24))
                    .foregroundStyle(.accent)
            }
            
            Text("今天有什么可以帮到你？")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(.primary)
            
            // 快捷提问网格（仿 Claude）
            LazyVGrid(columns: [.init(.flexible()), .init(.flexible())], spacing: 10) {
                ForEach(quickPrompts, id: \.title) { prompt in
                    QuickPromptCard(prompt: prompt) {
                        inputText = prompt.content
                        inputFocused = true
                    }
                }
            }
            .frame(maxWidth: 560)
            
            Spacer(minLength: 40)
        }
        .padding(.horizontal, 40)
    }
    
    let quickPrompts: [(title: String, icon: String, content: String)] = [
        ("解题辅导", "function", "帮我解一道数学二真题："),
        ("408 知识点", "cpu.fill", "解释408中的知识点："),
        ("英语写作", "pencil.and.scribble", "帮我写一篇考研英语二图表作文，图表内容是："),
        ("备考建议", "calendar.badge.clock", "现在距离考研还有285天，给我制定本周学习计划"),
        ("政治分析", "doc.text.fill", "分析这道政治大题的答题要点："),
        ("复试准备", "person.fill.checkmark", "ECNU 085404 复试上机考试应该怎么准备？"),
    ]
    
    // ── 底部输入区（完全重设计，仿 Claude 输入框）
    var inputArea: some View {
        VStack(spacing: 0) {
            // 附件预览条（有附件时显示）
            if !attachedFiles.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(attachedFiles.indices, id: \.self) { i in
                            AttachedFileChip(
                                name: attachedFiles[i].name
                            ) {
                                attachedFiles.remove(at: i)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
                .background(Color.primary.opacity(0.03))
                Divider()
            }
            
            // 主输入区
            HStack(alignment: .bottom, spacing: 10) {
                // 左侧：附件按钮
                VStack {
                    Spacer()
                    // 上传文件按钮（仿 Claude 的 + 按钮）
                    FileAttachMenu { url in
                        handleFileAttachment(url: url)
                    }
                    .padding(.bottom, 10)
                }
                
                // 输入框（多行，自适应高度）
                ZStack(alignment: .topLeading) {
                    if inputText.isEmpty {
                        Text("发送消息给 AI 助手…")
                            .font(.system(size: 14))
                            .foregroundStyle(.tertiary)
                            .padding(.top, 10)
                            .padding(.leading, 2)
                    }
                    
                    TextEditor(text: $inputText)
                        .font(.system(size: 14))
                        .scrollContentBackground(.hidden)
                        .background(.clear)
                        .frame(minHeight: 40, maxHeight: 180)
                        .focused($inputFocused)
                        .onKeyPress(.return) {
                            // Shift+Return 换行，Return 发送
                            // 通过检查 modifierFlags 实现（SwiftUI 限制，用方法代替）
                            return .ignored
                        }
                }
                
                // 右侧：发送/停止按钮
                VStack {
                    Spacer()
                    if isLoading {
                        Button(action: stopGeneration) {
                            Image(systemName: "stop.fill")
                                .font(.system(size: 13))
                                .foregroundStyle(.white)
                                .frame(width: 32, height: 32)
                                .background(Color.primary.opacity(0.6), in: Circle())
                        }
                        .buttonStyle(.plain)
                        .padding(.bottom, 8)
                    } else {
                        Button(action: sendMessage) {
                            Image(systemName: "arrow.up")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: 32, height: 32)
                                .background(
                                    inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                                        ? Color.primary.opacity(0.2)
                                        : Color.accent,
                                    in: Circle()
                                )
                        }
                        .buttonStyle(.plain)
                        .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        .padding(.bottom, 8)
                        .keyboardShortcut(.return, modifiers: .command)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 10)
            .padding(.bottom, 4)
            
            // 底部功能条（仿 Claude 底部工具栏）
            HStack(spacing: 4) {
                // 模型选择（仿 Claude 右下角模型选择器）
                Menu {
                    Button("glm-4-flash（免费）") { updateModel("glm-4-flash") }
                    Button("glm-4-air") { updateModel("glm-4-air") }
                    Button("glm-4-plus（付费）") { updateModel("glm-4-plus") }
                } label: {
                    HStack(spacing: 4) {
                        Text(currentModel)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(.secondary)
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.system(size: 9))
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 6))
                }
                .menuStyle(.borderlessButton)
                .fixedSize()
                
                Spacer()
                
                Text("⏎ 发送 · ⇧⏎ 换行")
                    .font(.system(size: 10))
                    .foregroundStyle(.quaternary)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 10)
        }
        .background(.ultraThinMaterial)
    }
    
    // ── 逻辑函数
    
    @State private var currentModel = "glm-4-flash"
    
    func updateModel(_ model: String) {
        currentModel = model
    }
    
    func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty && !isLoading else { return }
        
        // 自动生成标题（第一条消息）
        if session.messages.isEmpty && session.title.isEmpty {
            session.title = String(text.prefix(30))
            session.updatedAt = Date()
        }
        
        let userMsg = ChatMessage(role: "user", content: text)
        userMsg.attachments = attachedFiles.map { $0.name }
        userMsg.attachmentData = attachedFiles.map { $0.data }
        session.messages.append(userMsg)
        context.insert(userMsg)
        
        inputText = ""
        attachedFiles = []
        isLoading = true
        
        Task {
            await callGLM(userMessage: text)
        }
    }
    
    func callGLM(userMessage: String) async {
        // 构建历史上下文
        var messages: [[String: String]] = [
            ["role": "system", "content": GLMService.kaoyanSystemPrompt]
        ]
        // 加入历史消息（最近10条，避免 token 超限）
        let history = session.messages.suffix(10).filter { !$0.isStreaming }
        for msg in history {
            messages.append(["role": msg.role, "content": msg.content])
        }
        
        do {
            let response = try await GLMService.shared.chat(
                messages: messages,
                model: currentModel
            )
            
            await MainActor.run {
                let assistantMsg = ChatMessage(role: "assistant", content: response)
                
                // 检测是否包含代码块 → 设为 Artifact
                if let codeRange = response.range(of: "```[\\s\\S]+```", options: .regularExpression) {
                    let codeContent = String(response[codeRange])
                    assistantMsg.artifactContent = codeContent
                    assistantMsg.artifactType = "code"
                }
                
                session.messages.append(assistantMsg)
                context.insert(assistantMsg)
                session.updatedAt = Date()
                try? context.save()
                isLoading = false
            }
        } catch {
            await MainActor.run {
                let errorMsg = ChatMessage(role: "assistant", content: "❌ 请求失败：\(error.localizedDescription)")
                session.messages.append(errorMsg)
                context.insert(errorMsg)
                isLoading = false
            }
        }
    }
    
    func stopGeneration() {
        isLoading = false
        GLMService.shared.cancelCurrentRequest()
    }
    
    func handleFileAttachment(url: URL) {
        guard url.startAccessingSecurityScopedResource() else { return }
        defer { url.stopAccessingSecurityScopedResource() }
        if let data = try? Data(contentsOf: url) {
            attachedFiles.append((name: url.lastPathComponent, data: data))
        }
    }
    
    func handleDrop(providers: [NSItemProvider]) {
        for provider in providers {
            _ = provider.loadObject(ofClass: URL.self) { url, _ in
                guard let url else { return }
                DispatchQueue.main.async { handleFileAttachment(url: url) }
            }
        }
    }
    
    func exportChat() {
        let content = session.messages.map { msg in
            "**\(msg.isUser ? "你" : "AI")** (\(msg.createdAt.formatted())):\n\(msg.content)"
        }.joined(separator: "\n\n---\n\n")
        
        let panel = NSSavePanel()
        panel.nameFieldStringValue = "\(session.displayTitle).md"
        panel.allowedContentTypes = [.plainText]
        panel.begin { response in
            if response == .OK, let url = panel.url {
                try? content.write(to: url, atomically: true, encoding: .utf8)
            }
        }
    }
}
```

---

## 第四步：消息气泡（支持 Markdown + Artifacts 入口）

### 新建 `Views/Assistant/MessageBubble.swift`

```swift
import SwiftUI

struct MessageBubble: View {
    let message: ChatMessage
    var onArtifactTap: () -> Void
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if message.isUser {
                Spacer(minLength: 60)
                userBubble
            } else {
                assistantAvatar
                assistantBubble
                Spacer(minLength: 40)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 4)
    }
    
    // ── 用户气泡（右侧，深色背景）
    var userBubble: some View {
        VStack(alignment: .trailing, spacing: 6) {
            // 附件预览
            if !message.attachments.isEmpty {
                ForEach(message.attachments, id: \.self) { filename in
                    HStack(spacing: 6) {
                        Image(systemName: "doc.fill")
                            .font(.system(size: 11))
                        Text(filename)
                            .font(.system(size: 12))
                            .lineLimit(1)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.accent.opacity(0.2), in: RoundedRectangle(cornerRadius: 8))
                    .foregroundStyle(.accent)
                }
            }
            
            Text(message.content)
                .font(.system(size: 14))
                .textSelection(.enabled)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.primary.opacity(0.08), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
                )
        }
    }
    
    // ── AI 头像
    var assistantAvatar: some View {
        ZStack {
            Circle()
                .fill(Color.accent.opacity(0.15))
                .frame(width: 28, height: 28)
            Image(systemName: "sparkles")
                .font(.system(size: 12))
                .foregroundStyle(.accent)
        }
        .padding(.top, 2)
    }
    
    // ── AI 回复（左侧，支持 Markdown）
    var assistantBubble: some View {
        VStack(alignment: .leading, spacing: 8) {
            // 使用 SwiftUI 的 Text markdown 支持
            // 对于复杂 Markdown（代码块等），用自定义渲染
            MarkdownTextView(content: message.isStreaming ? message.content + "▌" : message.content)
                .textSelection(.enabled)
            
            // Artifact 预览按钮（有代码块时显示）
            if message.artifactContent != nil {
                Button(action: onArtifactTap) {
                    HStack(spacing: 8) {
                        Image(systemName: "rectangle.righthalf.inset.filled")
                            .font(.system(size: 12))
                        Text("查看 Artifact")
                            .font(.system(size: 12, weight: .medium))
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 10))
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 9)
                    .background(Color.accent.opacity(0.08), in: RoundedRectangle(cornerRadius: 10))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .strokeBorder(Color.accent.opacity(0.2), lineWidth: 0.5)
                    )
                    .foregroundStyle(.accent)
                }
                .buttonStyle(.plain)
            }
            
            // 消息操作按钮行（hover 时显示）
            MessageActionRow(message: message)
        }
    }
}

// 简易 Markdown 渲染（对代码块特殊处理）
struct MarkdownTextView: View {
    let content: String
    
    var body: some View {
        // 将代码块提取出来单独渲染，其余部分用 AttributedString
        let parts = parseContent(content)
        
        VStack(alignment: .leading, spacing: 8) {
            ForEach(parts.indices, id: \.self) { i in
                let part = parts[i]
                if part.isCode {
                    // 代码块
                    VStack(alignment: .leading, spacing: 0) {
                        // 语言标签
                        HStack {
                            Text(part.language.isEmpty ? "code" : part.language)
                                .font(.system(size: 10, weight: .medium))
                                .foregroundStyle(.secondary)
                            Spacer()
                            Button {
                                NSPasteboard.general.clearContents()
                                NSPasteboard.general.setString(part.text, forType: .string)
                            } label: {
                                Label("复制", systemImage: "doc.on.doc")
                                    .font(.system(size: 10))
                                    .foregroundStyle(.secondary)
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.primary.opacity(0.06))
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            Text(part.text)
                                .font(.system(size: 12.5, design: .monospaced))
                                .textSelection(.enabled)
                                .padding(12)
                        }
                    }
                    .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 8))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
                    )
                } else {
                    // 普通文本（支持基础 Markdown）
                    Text(try! AttributedString(markdown: part.text,
                         options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)))
                        .font(.system(size: 14))
                        .textSelection(.enabled)
                }
            }
        }
    }
    
    struct ContentPart {
        let text: String
        let isCode: Bool
        let language: String
    }
    
    func parseContent(_ text: String) -> [ContentPart] {
        var parts: [ContentPart] = []
        let pattern = "```(\\w*)\\n([\\s\\S]*?)```"
        let regex = try? NSRegularExpression(pattern: pattern)
        let ns = text as NSString
        var lastEnd = 0
        
        regex?.enumerateMatches(in: text, range: NSRange(text.startIndex..., in: text)) { match, _, _ in
            guard let match else { return }
            let preRange = NSRange(location: lastEnd, length: match.range.location - lastEnd)
            if preRange.length > 0 {
                parts.append(ContentPart(text: ns.substring(with: preRange), isCode: false, language: ""))
            }
            let lang = ns.substring(with: match.range(at: 1))
            let code = ns.substring(with: match.range(at: 2))
            parts.append(ContentPart(text: code, isCode: true, language: lang))
            lastEnd = match.range.location + match.range.length
        }
        
        let remaining = NSRange(location: lastEnd, length: ns.length - lastEnd)
        if remaining.length > 0 {
            parts.append(ContentPart(text: ns.substring(with: remaining), isCode: false, language: ""))
        }
        
        return parts.isEmpty ? [ContentPart(text: text, isCode: false, language: "")] : parts
    }
}

// 消息操作行（复制、重新生成等）
struct MessageActionRow: View {
    let message: ChatMessage
    @State private var isHovered = false
    @State private var copied = false
    
    var body: some View {
        HStack(spacing: 2) {
            // 复制
            Button {
                NSPasteboard.general.clearContents()
                NSPasteboard.general.setString(message.content, forType: .string)
                copied = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) { copied = false }
            } label: {
                Label(copied ? "已复制" : "复制", systemImage: copied ? "checkmark" : "doc.on.doc")
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 6))
        }
        .opacity(isHovered ? 1 : 0)
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
    }
}

// 思考中动画
struct ThinkingIndicator: View {
    @State private var phase = 0
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color.accent.opacity(0.15))
                    .frame(width: 28, height: 28)
                Image(systemName: "sparkles")
                    .font(.system(size: 12))
                    .foregroundStyle(.accent)
            }
            
            HStack(spacing: 4) {
                ForEach(0..<3) { i in
                    Circle()
                        .fill(Color.secondary.opacity(phase == i ? 1.0 : 0.3))
                        .frame(width: 6, height: 6)
                        .animation(
                            .easeInOut(duration: 0.4).repeatForever().delay(Double(i) * 0.15),
                            value: phase
                        )
                }
            }
            Spacer()
        }
        .onAppear {
            withAnimation { phase = (phase + 1) % 3 }
        }
    }
}
```

---

## 第五步：Artifact 侧边栏

### 新建 `Views/Assistant/ArtifactPanel.swift`

```swift
import SwiftUI

struct ArtifactPanel: View {
    let content: String
    let type: String
    let onClose: () -> Void
    
    @State private var showingPreview = false
    
    var body: some View {
        VStack(spacing: 0) {
            // 标题栏
            HStack {
                Image(systemName: "rectangle.righthalf.inset.filled")
                    .font(.system(size: 13))
                    .foregroundStyle(.accent)
                Text("Artifact")
                    .font(.system(size: 14, weight: .semibold))
                Spacer()
                
                // 复制全部
                Button {
                    NSPasteboard.general.clearContents()
                    NSPasteboard.general.setString(content, forType: .string)
                } label: {
                    Image(systemName: "doc.on.doc")
                        .font(.system(size: 12))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .help("复制全部")
                
                // 关闭
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .padding(.leading, 4)
                .help("关闭")
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.bar)
            
            Divider()
            
            // 代码内容（带行号）
            ScrollView {
                HStack(alignment: .top, spacing: 0) {
                    // 行号
                    let lines = content.components(separatedBy: "\n")
                    VStack(alignment: .trailing, spacing: 0) {
                        ForEach(lines.indices, id: \.self) { i in
                            Text("\(i + 1)")
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundStyle(.quaternary)
                                .frame(minWidth: 32)
                                .padding(.vertical, 0.5)
                        }
                    }
                    .padding(.leading, 12)
                    .padding(.top, 14)
                    
                    // 代码
                    Text(content)
                        .font(.system(size: 12.5, design: .monospaced))
                        .textSelection(.enabled)
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                }
            }
        }
        .background(Color(nsColor: .windowBackgroundColor))
    }
}
```

---

## 第六步：快捷提问卡片、附件菜单、文件芯片

```swift
// QuickPromptCard
struct QuickPromptCard: View {
    let prompt: (title: String, icon: String, content: String)
    let onTap: () -> Void
    @State private var isHovered = false
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 10) {
                Image(systemName: prompt.icon)
                    .font(.system(size: 14))
                    .foregroundStyle(.accent)
                    .frame(width: 20)
                Text(prompt.title)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.primary)
                Spacer()
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(
                isHovered ? Color.primary.opacity(0.07) : Color.primary.opacity(0.04),
                in: RoundedRectangle(cornerRadius: 12)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
            )
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.12), value: isHovered)
    }
}

// 文件附件菜单（仿 Claude 的 + 按钮）
struct FileAttachMenu: View {
    let onFileSelected: (URL) -> Void
    @State private var showingFilePicker = false
    @State private var showingImagePicker = false
    
    var body: some View {
        Menu {
            Button {
                showingFilePicker = true
            } label: {
                Label("上传文件", systemImage: "doc.fill")
            }
            Button {
                showingImagePicker = true
            } label: {
                Label("上传图片", systemImage: "photo.fill")
            }
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
                .frame(width: 32, height: 32)
                .background(Color.primary.opacity(0.07), in: Circle())
        }
        .menuStyle(.borderlessButton)
        .fixedSize()
        .fileImporter(isPresented: $showingFilePicker,
                      allowedContentTypes: [.item],
                      allowsMultipleSelection: false) { result in
            if case .success(let urls) = result, let url = urls.first {
                onFileSelected(url)
            }
        }
        .fileImporter(isPresented: $showingImagePicker,
                      allowedContentTypes: [.image],
                      allowsMultipleSelection: false) { result in
            if case .success(let urls) = result, let url = urls.first {
                onFileSelected(url)
            }
        }
    }
}

// 已附加文件的芯片
struct AttachedFileChip: View {
    let name: String
    let onRemove: () -> Void
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: name.hasSuffix(".pdf") ? "doc.fill" : "photo.fill")
                .font(.system(size: 11))
            Text(name)
                .font(.system(size: 12))
                .lineLimit(1)
                .frame(maxWidth: 120)
            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.system(size: 9))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color.accent.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
        .foregroundStyle(.accent)
    }
}
```

---

## 第七步：欢迎页 + Customize Sheet

```swift
// WelcomeView（无会话选中时的主区域）
struct WelcomeView: View {
    let onNewChat: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            ZStack {
                Circle().fill(Color.accent.opacity(0.1)).frame(width: 72, height: 72)
                Image(systemName: "sparkles").font(.system(size: 32)).foregroundStyle(.accent)
            }
            Text("考研 AI 助手").font(.system(size: 24, weight: .bold))
            Text("数学 · 英语二 · 408 · 政治 · 备考规划").font(.system(size: 14)).foregroundStyle(.secondary)
            Button("开始新对话", action: onNewChat).buttonStyle(.borderedProminent).keyboardShortcut("n", modifiers: .command)
            Spacer()
        }
    }
}

// Customize Sheet
struct CustomizeSheet: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("ai_system_prompt") private var systemPrompt = GLMService.kaoyanSystemPrompt
    @AppStorage("ai_model") private var model = "glm-4-flash"
    @AppStorage("ai_api_key") private var apiKey = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("自定义 AI 助手").font(.system(size: 18, weight: .bold))
            
            VStack(alignment: .leading, spacing: 6) {
                Text("模型").font(.system(size: 12)).foregroundStyle(.secondary)
                Picker("", selection: $model) {
                    Text("glm-4-flash（免费）").tag("glm-4-flash")
                    Text("glm-4-air").tag("glm-4-air")
                    Text("glm-4-plus（付费）").tag("glm-4-plus")
                }
                .pickerStyle(.segmented)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text("API Key").font(.system(size: 12)).foregroundStyle(.secondary)
                SecureField("输入 GLM API Key", text: $apiKey)
                    .textFieldStyle(.roundedBorder)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text("System Prompt").font(.system(size: 12)).foregroundStyle(.secondary)
                TextEditor(text: $systemPrompt)
                    .frame(height: 160)
                    .font(.system(size: 12, design: .monospaced))
                    .padding(8)
                    .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 8))
                    .scrollContentBackground(.hidden)
            }
            
            HStack {
                Button("恢复默认") { systemPrompt = GLMService.kaoyanSystemPrompt }
                    .foregroundStyle(.secondary)
                    .buttonStyle(.plain)
                Spacer()
                Button("完成") { dismiss() }
                    .buttonStyle(.borderedProminent)
                    .keyboardShortcut(.return, modifiers: .command)
            }
        }
        .padding(28)
        .frame(width: 520, height: 500)
    }
}
```

---

## 第八步：更新 GLMService

在 `Services/GLMService.swift` 中新增：
1. `static let kaoyanSystemPrompt` 常量（从 APP_CONTENT.md 的 System Prompt 内容）
2. `func cancelCurrentRequest()` — 用 Task.cancel() 实现停止生成
3. `func chat(messages:model:) async throws -> String` — 接受完整 messages 数组

---

## 编译检查清单

- [ ] `ChatProject` 模型注册到 modelContainer
- [ ] 左侧面板：新建对话、对话列表、搜索 正常工作
- [ ] 点击对话 → 右侧 ChatDetailView 正确加载历史消息
- [ ] 底部输入框：Enter 发送，Shift+Enter 换行
- [ ] 点 + 按钮 → 文件选择器弹出 → 附件芯片显示
- [ ] 拖拽文件到对话区 → 添加附件
- [ ] AI 回复中的代码块 → 显示「查看 Artifact」按钮
- [ ] 点击 Artifact → 右侧面板展开（带行号）
- [ ] 模型选择 Picker 正常切换
- [ ] Customize sheet → 修改 System Prompt 和 API Key
- [ ] 快捷提问卡片点击 → 填充到输入框

---

*适用版本：Xcode 26.3 · macOS Tahoe 26.2*
