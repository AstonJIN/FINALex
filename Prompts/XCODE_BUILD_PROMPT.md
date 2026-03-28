# 考研知识库 · macOS App
# Claude Code 完整构建 Prompt

---

## 你是谁，你要做什么

你是一个 SwiftUI + macOS 专家。你要从零构建一个 macOS 原生 App，
名称：**考研知识库**，Bundle ID：`com.kaoyan.knowledgebase`

这个 App 是一个备考华东师范大学计算机技术专硕（085404）的个人知识管理工具，
包含备考信息展示、笔记管理、AI 对话助手三大模块。

目标用户：安徽师范大学 CS 大三学生，2026年12月考研。

---

## 开发环境要求

- macOS 14+ (Sonoma) 或 macOS 15 (Sequoia)
- Xcode 16+
- Swift 5.10+
- 最低部署目标：macOS 14.0
- 框架：SwiftUI + SwiftData + CloudKit（可选）

---

## 第一步：创建 Xcode 项目

```
File → New → Project
→ macOS → App
→ Product Name: KaoyanKB
→ Interface: SwiftUI
→ Storage: SwiftData
→ Bundle ID: com.kaoyan.knowledgebase
```

---

## 第二步：整体架构

```
KaoyanKB/
├── KaoyanKBApp.swift          # @main 入口
├── ContentView.swift          # 根视图：NavigationSplitView
│
├── Models/                    # SwiftData 数据模型
│   ├── Note.swift             # 笔记/错题
│   ├── ChatSession.swift      # AI 对话会话
│   ├── ChatMessage.swift      # 对话消息
│   ├── Todo.swift             # 待办事项
│   └── KnowledgePoint.swift   # 知识点
│
├── Views/
│   ├── Sidebar/
│   │   └── SidebarView.swift
│   ├── Home/
│   │   └── HomeView.swift
│   ├── Timeline/
│   │   └── TimelineView.swift
│   ├── Schools/
│   │   ├── ECNUView.swift
│   │   └── SchoolListView.swift
│   ├── Subjects/
│   │   ├── SubjectView.swift      # 通用科目模板
│   │   ├── MathView.swift
│   │   ├── EnglishView.swift
│   │   ├── CS408View.swift
│   │   └── PoliticsView.swift
│   ├── Assistant/
│   │   ├── AssistantView.swift    # AI 助手主视图
│   │   ├── ChatHistoryPanel.swift # 左侧历史面板
│   │   ├── MessageBubble.swift    # 消息气泡组件
│   │   └── ChatInputView.swift    # 输入框
│   ├── Interview/
│   │   └── InterviewView.swift
│   └── Resources/
│       └── ResourcesView.swift
│
├── Components/                # 复用 UI 组件
│   ├── GlassCard.swift        # Liquid Glass 卡片
│   ├── StatBox.swift          # 统计数字卡片
│   ├── NoticeView.swift       # 提示条
│   ├── ProgressRow.swift      # 进度条行
│   ├── TimelineEntry.swift    # 时间轴条目
│   └── TagLabel.swift         # 标签
│
├── Services/
│   ├── GLMService.swift       # GLM API 调用
│   └── ExportService.swift    # JSON 导出
│
├── Data/
│   └── SeedData.swift         # 初始知识库数据
│
└── Extensions/
    ├── Color+App.swift        # 颜色系统
    └── View+Glass.swift       # 玻璃效果修饰符
```

---

## 第三步：设计系统（必须严格遵守）

### 3.1 颜色系统 `Color+App.swift`

```swift
import SwiftUI

extension Color {
    // 背景层
    static let appBg          = Color(red: 0.05, green: 0.07, blue: 0.12)
    
    // 文字
    static let textPrimary    = Color.white
    static let textSecondary  = Color.white.opacity(0.55)
    static let textTertiary   = Color.white.opacity(0.28)
    
    // 强调色（Apple 系统蓝）
    static let accent         = Color(red: 0.04, green: 0.52, blue: 1.0)
    static let accentGreen    = Color(red: 0.19, green: 0.82, blue: 0.35)
    static let accentPurple   = Color(red: 0.55, green: 0.34, blue: 0.84)
    static let accentRed      = Color(red: 1.0,  green: 0.42, blue: 0.42)
    static let accentGold     = Color(red: 1.0,  green: 0.84, blue: 0.04)
    
    // 玻璃层
    static let glassFill      = Color.white.opacity(0.07)
    static let glassBorder    = Color.white.opacity(0.13)
    static let glassHighlight = Color.white.opacity(0.22)
    
    // 侧边栏选中
    static let sidebarActive  = Color.accent.opacity(0.22)
}
```

### 3.2 Liquid Glass 效果 `View+Glass.swift`

macOS 14+ 有原生 `.glassBackgroundEffect()` 修饰符，优先使用系统原生材质。

```swift
import SwiftUI

// 主卡片修饰符：使用系统原生玻璃材质
struct GlassCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 16
    
    func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.regularMaterial)          // 系统材质，自动适配深浅色
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(Color.white.opacity(0.04))
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .strokeBorder(
                                LinearGradient(
                                    colors: [
                                        Color.white.opacity(0.22),
                                        Color.white.opacity(0.06)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 0.8
                            )
                    }
                    .shadow(color: .black.opacity(0.3), radius: 20, x: 0, y: 8)
            }
    }
}

// 深色强调玻璃（用于 AI 助手背景等）
struct DarkGlassModifier: ViewModifier {
    var cornerRadius: CGFloat = 16
    
    func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(Color.black.opacity(0.25))
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .strokeBorder(Color.white.opacity(0.1), lineWidth: 0.6)
                    }
            }
    }
}

extension View {
    func glassCard(cornerRadius: CGFloat = 16) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius))
    }
    
    func darkGlass(cornerRadius: CGFloat = 16) -> some View {
        modifier(DarkGlassModifier(cornerRadius: cornerRadius))
    }
}
```

### 3.3 App 背景 `KaoyanKBApp.swift`

```swift
import SwiftUI
import SwiftData

@main
struct KaoyanKBApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 900, minHeight: 600)
                .preferredColorScheme(.dark)      // 强制深色模式
        }
        .windowStyle(.hiddenTitleBar)             // 隐藏标题栏，全沉浸
        .defaultSize(width: 1200, height: 780)
        .modelContainer(for: [
            Note.self,
            ChatSession.self,
            ChatMessage.self,
            Todo.self,
            KnowledgePoint.self,
        ])
    }
}
```

### 3.4 动画规范

```swift
// Spring 动画（所有交互动效统一用这个）
.animation(.spring(response: 0.4, dampingFraction: 0.7), value: someState)

// 卡片 hover 上浮
.scaleEffect(isHovered ? 1.02 : 1.0)
.offset(y: isHovered ? -2 : 0)
.shadow(radius: isHovered ? 24 : 12)

// 页面切换淡入
.transition(.opacity.combined(with: .move(edge: .trailing)))
```

---

## 第四步：根视图与导航 `ContentView.swift`

```swift
import SwiftUI

enum AppPage: String, CaseIterable, Identifiable {
    case home        = "home"
    case timeline    = "timeline"
    case ecnu        = "ecnu"
    case schools     = "schools"
    case math        = "math"
    case english     = "english"
    case cs408       = "cs408"
    case politics    = "politics"
    case interview   = "interview"
    case resources   = "resources"
    case assistant   = "assistant"
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .home:       return "首页"
        case .timeline:   return "备考时间轴"
        case .ecnu:       return "华东师范大学"
        case .schools:    return "备选院校"
        case .math:       return "数学二"
        case .english:    return "英语二"
        case .cs408:      return "408"
        case .politics:   return "政治"
        case .interview:  return "复试准备"
        case .resources:  return "书目与课程"
        case .assistant:  return "考研助手"
        }
    }
    
    var icon: String {
        switch self {
        case .home:       return "house.fill"
        case .timeline:   return "calendar"
        case .ecnu:       return "building.columns.fill"
        case .schools:    return "list.bullet"
        case .math:       return "function"
        case .english:    return "textformat.abc"
        case .cs408:      return "cpu.fill"
        case .politics:   return "doc.text.fill"
        case .interview:  return "person.fill.checkmark"
        case .resources:  return "books.vertical.fill"
        case .assistant:  return "sparkles"
        }
    }
    
    var accentColor: Color {
        switch self {
        case .math:       return .accentGold
        case .english:    return .accent
        case .cs408:      return .accentRed
        case .politics:   return .accentGreen
        case .assistant:  return .accentPurple
        case .ecnu:       return .accentRed
        default:          return .accent
        }
    }
}

struct ContentView: View {
    @State private var selectedPage: AppPage = .home
    
    var body: some View {
        NavigationSplitView {
            SidebarView(selectedPage: $selectedPage)
                .navigationSplitViewColumnWidth(min: 200, ideal: 220, max: 240)
        } detail: {
            ZStack {
                // 全局渐变背景
                MeshGradientBackground()
                    .ignoresSafeArea()
                
                // 页面内容
                Group {
                    switch selectedPage {
                    case .home:       HomeView()
                    case .timeline:   TimelineView()
                    case .ecnu:       ECNUView()
                    case .schools:    SchoolListView()
                    case .math:       SubjectView(subject: .math)
                    case .english:    SubjectView(subject: .english)
                    case .cs408:      SubjectView(subject: .cs408)
                    case .politics:   SubjectView(subject: .politics)
                    case .interview:  InterviewView()
                    case .resources:  ResourcesView()
                    case .assistant:  AssistantView()
                    }
                }
                .id(selectedPage)
                .transition(.opacity.animation(.easeInOut(duration: 0.2)))
            }
        }
        .navigationSplitViewStyle(.balanced)
    }
}

// Mesh Gradient 背景（macOS 15+原生，低版本用LinearGradient模拟）
struct MeshGradientBackground: View {
    var body: some View {
        if #available(macOS 15.0, *) {
            MeshGradient(
                width: 3, height: 3,
                points: [
                    [0, 0], [0.5, 0], [1, 0],
                    [0, 0.5], [0.5, 0.5], [1, 0.5],
                    [0, 1], [0.5, 1], [1, 1]
                ],
                colors: [
                    Color(red:0.08,green:0.06,blue:0.18),
                    Color(red:0.05,green:0.08,blue:0.20),
                    Color(red:0.06,green:0.10,blue:0.22),
                    Color(red:0.10,green:0.08,blue:0.20),
                    Color(red:0.07,green:0.10,blue:0.18),
                    Color(red:0.04,green:0.12,blue:0.22),
                    Color(red:0.06,green:0.08,blue:0.16),
                    Color(red:0.05,green:0.10,blue:0.18),
                    Color(red:0.08,green:0.08,blue:0.20),
                ]
            )
        } else {
            LinearGradient(
                colors: [
                    Color(red:0.08,green:0.06,blue:0.18),
                    Color(red:0.05,green:0.10,blue:0.22),
                    Color(red:0.06,green:0.08,blue:0.16),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
}
```

---

## 第五步：侧边栏 `SidebarView.swift`

```swift
import SwiftUI

struct SidebarView: View {
    @Binding var selectedPage: AppPage
    
    // 侧边栏分组
    let groups: [(String, [AppPage])] = [
        ("总览", [.home, .timeline]),
        ("院校", [.ecnu, .schools]),
        ("科目", [.math, .english, .cs408, .politics]),
        ("其他", [.interview, .resources]),
        ("AI", [.assistant]),
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            
            // Logo 区
            VStack(alignment: .leading, spacing: 4) {
                Text("考研知识库")
                    .font(.system(size: 17, weight: .bold, design: .default))
                    .foregroundStyle(.white)
                Text("ECNU CS 2027")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.textTertiary)
                    .tracking(1.5)
            }
            .padding(.horizontal, 16)
            .padding(.top, 20)
            .padding(.bottom, 16)
            
            Divider()
                .background(Color.white.opacity(0.08))
                .padding(.horizontal, 12)
            
            // 倒计时
            CountdownRow()
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
            
            Divider()
                .background(Color.white.opacity(0.08))
                .padding(.horizontal, 12)
                .padding(.bottom, 8)
            
            // 导航列表
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(groups, id: \.0) { group in
                        SidebarGroup(
                            title: group.0,
                            pages: group.1,
                            selectedPage: $selectedPage
                        )
                    }
                }
                .padding(.horizontal, 8)
                .padding(.bottom, 16)
            }
        }
        .frame(maxHeight: .infinity, alignment: .topLeading)
        .background(.ultraThinMaterial)
    }
}

struct SidebarGroup: View {
    let title: String
    let pages: [AppPage]
    @Binding var selectedPage: AppPage
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title.uppercased())
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(.textTertiary)
                .tracking(1.8)
                .padding(.horizontal, 10)
                .padding(.top, 16)
                .padding(.bottom, 4)
            
            ForEach(pages) { page in
                SidebarItem(page: page, isSelected: selectedPage == page) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                        selectedPage = page
                    }
                }
            }
        }
    }
}

struct SidebarItem: View {
    let page: AppPage
    let isSelected: Bool
    let action: () -> Void
    
    @State private var isHovered = false
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: page.icon)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(isSelected ? page.accentColor : .textSecondary)
                    .frame(width: 18)
                
                Text(page.title)
                    .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                    .foregroundStyle(isSelected ? .white : .textSecondary)
                
                Spacer()
                
                // AI 页面显示特殊徽章
                if page == .assistant {
                    Text("GLM")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(.accentGreen)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(
                            Capsule()
                                .fill(Color.accentGreen.opacity(0.15))
                                .overlay(Capsule().strokeBorder(Color.accentGreen.opacity(0.3), lineWidth: 0.6))
                        )
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(page.accentColor.opacity(0.18))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .strokeBorder(page.accentColor.opacity(0.35), lineWidth: 0.6)
                        )
                } else if isHovered {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(Color.white.opacity(0.06))
                }
            }
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
        .animation(.spring(response: 0.3), value: isSelected)
    }
}

struct CountdownRow: View {
    @State private var daysLeft: Int = 0
    
    let examDate = Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 20))!
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "timer")
                .font(.system(size: 11))
                .foregroundStyle(.textTertiary)
            Text("还有")
                .font(.system(size: 11))
                .foregroundStyle(.textTertiary)
            Text("\(daysLeft)")
                .font(.system(size: 13, weight: .bold, design: .monospaced))
                .foregroundStyle(.accentRed)
            Text("天")
                .font(.system(size: 11))
                .foregroundStyle(.textTertiary)
            Spacer()
        }
        .padding(.horizontal, 10)
        .onAppear { updateCountdown() }
    }
    
    func updateCountdown() {
        let diff = Calendar.current.dateComponents([.day], from: Date(), to: examDate)
        daysLeft = max(0, diff.day ?? 0)
    }
}
```

---

## 第六步：通用组件

### `GlassCard.swift`

```swift
import SwiftUI

struct GlassCard<Content: View>: View {
    let title: String
    var subtitle: String? = nil
    var accentColor: Color = .accent
    var cornerRadius: CGFloat = 16
    @ViewBuilder var content: () -> Content
    
    @State private var isHovered = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 卡片标题
            if !title.isEmpty {
                HStack {
                    Text(title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                    if let subtitle {
                        Spacer()
                        Text(subtitle)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(.textTertiary)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 14)
                
                Divider()
                    .background(Color.white.opacity(0.07))
            }
            
            content()
        }
        .glassCard(cornerRadius: cornerRadius)
        .scaleEffect(isHovered ? 1.005 : 1.0)
        .offset(y: isHovered ? -1 : 0)
        .onHover { isHovered = $0 }
        .animation(.spring(response: 0.35, dampingFraction: 0.75), value: isHovered)
    }
}
```

### `NoticeView.swift`

```swift
import SwiftUI

enum NoticeType {
    case info, tip, warn, alert
    
    var color: Color {
        switch self {
        case .info:  return .accent
        case .tip:   return .accentGreen
        case .warn:  return .accentGold
        case .alert: return .accentRed
        }
    }
    
    var icon: String {
        switch self {
        case .info:  return "info.circle.fill"
        case .tip:   return "lightbulb.fill"
        case .warn:  return "exclamationmark.triangle.fill"
        case .alert: return "exclamationmark.circle.fill"
        }
    }
}

struct NoticeView: View {
    let type: NoticeType
    let text: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: type.icon)
                .font(.system(size: 14))
                .foregroundStyle(type.color)
                .padding(.top, 1)
            
            Text(text)
                .font(.system(size: 13))
                .foregroundStyle(Color.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .background {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(type.color.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .strokeBorder(type.color.opacity(0.25), lineWidth: 0.6)
                )
        }
    }
}
```

### `StatBox.swift`

```swift
import SwiftUI

struct StatBox: View {
    let number: String
    let label: String
    var color: Color = .accent
    
    @State private var isHovered = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(number)
                .font(.system(size: 32, weight: .bold, design: .monospaced))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.white, color.opacity(0.8)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .minimumScaleFactor(0.6)
            
            Text(label)
                .font(.system(size: 12))
                .foregroundStyle(.textTertiary)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(.regularMaterial)
                .overlay {
                    // 顶部高光线
                    VStack {
                        LinearGradient(
                            colors: [.white.opacity(0.2), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .frame(height: 0.8)
                        Spacer()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.1), lineWidth: 0.6)
                }
        }
        .shadow(color: .black.opacity(0.2), radius: isHovered ? 16 : 8)
        .scaleEffect(isHovered ? 1.02 : 1.0)
        .onHover { isHovered = $0 }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isHovered)
    }
}
```

---

## 第七步：SwiftData 模型

### `Note.swift`

```swift
import SwiftData
import Foundation

@Model
class Note {
    var id: UUID
    var subject: String      // "math" / "english" / "cs408" / "politics"
    var module: String       // 408子模块："dataStructure" / "os" / "computerOrg" / "network"
    var content: String
    var isStarred: Bool
    var createdAt: Date
    var updatedAt: Date
    
    init(subject: String, module: String = "", content: String) {
        self.id = UUID()
        self.subject = subject
        self.module = module
        self.content = content
        self.isStarred = false
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}
```

### `ChatSession.swift` + `ChatMessage.swift`

```swift
import SwiftData
import Foundation

@Model
class ChatSession {
    var id: UUID
    var title: String
    var createdAt: Date
    var updatedAt: Date
    @Relationship(deleteRule: .cascade) var messages: [ChatMessage]
    
    init(title: String = "新对话") {
        self.id = UUID()
        self.title = title
        self.createdAt = Date()
        self.updatedAt = Date()
        self.messages = []
    }
    
    var userMessageCount: Int {
        messages.filter { $0.role == "user" }.count
    }
}

@Model
class ChatMessage {
    var id: UUID
    var role: String          // "user" / "assistant" / "error"
    var content: String
    var createdAt: Date
    var session: ChatSession?
    
    init(role: String, content: String) {
        self.id = UUID()
        self.role = role
        self.content = content
        self.createdAt = Date()
    }
}
```

### `Todo.swift`

```swift
import SwiftData
import Foundation

@Model
class Todo {
    var id: UUID
    var text: String
    var isDone: Bool
    var createdAt: Date
    
    init(text: String) {
        self.id = UUID()
        self.text = text
        self.isDone = false
        self.createdAt = Date()
    }
}
```

---

## 第八步：知识库静态数据 `SeedData.swift`

```swift
import Foundation

// ============================================================
// 知识库数据 — 修改这里更新内容，不需要动 UI 代码
// ============================================================

struct KBData {
    
    static let meta = KBMeta(
        target: "华东师范大学 085404 计算机技术",
        school: "安徽师范大学",
        major: "计算机科学与技术",
        examDate: DateComponents(calendar: .current, year: 2026, month: 12, day: 20).date!,
        currentPhase: "基础期"
    )
    
    static let homeStats: [StatItem] = [
        StatItem(number: "9", label: "备考月数", color: "accent"),
        StatItem(number: "4", label: "初试科目", color: "gold"),
        StatItem(number: "43+", label: "统考名额", color: "green"),
        StatItem(number: "340", label: "目标初试分", color: "red"),
    ]
    
    static let defaultTodos: [String] = [
        "下载墨墨背单词，今天开始背第一批",
        "B站搜"汤家凤数学二基础班2026"，看第一节",
        "确认大三下学期数据结构/操作系统课表",
        "加入华东师范大学CS考研交流群",
        "查看华师大2025年招生简章（研招网）",
    ]
    
    static let subjectWeights: [SubjectWeight] = [
        SubjectWeight(name: "408 专业课", percent: 35, colorName: "red"),
        SubjectWeight(name: "数学二",     percent: 30, colorName: "gold"),
        SubjectWeight(name: "英语二",     percent: 22, colorName: "blue"),
        SubjectWeight(name: "政治",       percent: 13, colorName: "green"),
    ]
    
    // ── 备考时间轴 ──────────────────────────────────────────
    static let timeline: [TimelineEntry] = [
        TimelineEntry(
            period: "2026年3月 — 6月",
            title: "基础期",
            isCurrent: true,
            tasks: [
                "每天英语单词200个，雷打不动",
                "汤家凤数学二基础班（高数→线代）",
                "大三数据结构、操作系统课程认真上",
                "初步了解目标院校信息",
                "不用碰政治，不要焦虑",
            ]
        ),
        TimelineEntry(
            period: "2026年6月 — 8月（暑假）",
            title: "强化期 ★ 最关键",
            isCurrent: false,
            tasks: [
                "每天8小时以上全科备考",
                "数学真题+660题/1000题刷遍",
                "英语近10年真题阅读精读",
                "王道四本书依次过完",
                "开始LeetCode刷题（为复试上机）",
            ]
        ),
        TimelineEntry(
            period: "2026年9月 — 11月",
            title: "冲刺期",
            isCurrent: false,
            tasks: [
                "数学近15年真题模拟考试状态",
                "408近10年真题逐年攻克",
                "英语作文模板背诵+模拟写作",
                "政治9月正式启动：精讲精练+1000题",
                "每周完整模拟一次全科",
            ]
        ),
        TimelineEntry(
            period: "2026年12月",
            title: "决战期",
            isCurrent: false,
            tasks: [
                "只看错题，不做新题",
                "全科模拟至少2次",
                "政治：全力背肖四大题",
                "调整作息对齐考试时间",
            ]
        ),
    ]
    
    // ── 华东师范大学数据 ────────────────────────────────────
    static let ecnuHistory: [ECNUYear] = [
        ECNUYear(year: "2024", line: 340, entered: 30, admitted: 21, min: nil,  avg: nil,  max: nil),
        ECNUYear(year: "2023", line: 333, entered: 26, admitted: 17, min: 335,  avg: 366,  max: 408),
        ECNUYear(year: "2022", line: 349, entered: 33, admitted: 22, min: 358,  avg: 376,  max: 401),
        ECNUYear(year: "2021", line: 349, entered: nil, admitted: nil, min: nil, avg: nil, max: nil),
    ]
    
    static let ecnuMajors: [ECNUMajor] = [
        ECNUMajor(code: "085404", name: "计算机技术",     college: "计算机学院",     note: "首选 · 最对口", tier: .primary),
        ECNUMajor(code: "085405", name: "软件工程",       college: "软件工程学院",   note: "备选",          tier: .secondary),
        ECNUMajor(code: "085410", name: "人工智能",       college: "计算机/卓越工程", note: "竞争较激烈",    tier: .secondary),
        ECNUMajor(code: "085400", name: "大数据技术与工程", college: "数据科学学院", note: "竞争最小",       tier: .safe),
    ]
    
    // ── 备选院校 ────────────────────────────────────────────
    static let schools: [SchoolTier] = [
        SchoolTier(tier: "保底", emoji: "🟢", schools: [
            SchoolItem(name: "安徽大学",       tag: "211", city: "合肥", note: "省内首选，竞争相对小"),
            SchoolItem(name: "上海理工大学",   tag: "双非", city: "上海", note: "上海地区，性价比高"),
            SchoolItem(name: "杭州电子科技大学", tag: "双非", city: "杭州", note: "CS/电子强，双非优选"),
            SchoolItem(name: "浙江工业大学",   tag: "双非", city: "杭州", note: "省属重点"),
        ]),
        SchoolTier(tier: "主攻", emoji: "⭐", schools: [
            SchoolItem(name: "合肥工业大学（上海研究院）", tag: "211", city: "上海", note: "211+上海，性价比极高"),
            SchoolItem(name: "上海大学",       tag: "211", city: "上海", note: "难度适中，上海户口友好"),
            SchoolItem(name: "苏州大学",       tag: "211", city: "苏州", note: "地理位置优越"),
            SchoolItem(name: "南京理工大学",   tag: "211", city: "南京", note: "理工强校"),
            SchoolItem(name: "南京航空航天大学", tag: "211", city: "南京", note: "部属高校"),
        ]),
        SchoolTier(tier: "冲刺", emoji: "🔴", schools: [
            SchoolItem(name: "华东师范大学",   tag: "985", city: "上海", note: "主攻目标"),
            SchoolItem(name: "同济大学",       tag: "985", city: "上海", note: "偏工程应用"),
            SchoolItem(name: "东南大学",       tag: "985", city: "南京", note: "CS极强，江苏顶尖"),
            SchoolItem(name: "浙江大学",       tag: "985", city: "杭州", note: "CS全国顶尖"),
        ]),
    ]
    
    // ── 科目数据 ────────────────────────────────────────────
    static let subjects: [String: SubjectData] = [
        "math": SubjectData(
            key: "math",
            title: "数学二",
            subtitle: "没有概率论。比你想的要少。",
            score: "满分 150 分 · 目标 130+",
            noticeType: "tip",
            noticeText: "数学二不考概率论。只有高等数学+线性代数，比数学一少约20%内容。",
            plan: [
                PlanItem(phase: "3–6月", task: "汤家凤/张宇数学二基础班视频，逐章理解，不急刷题"),
                PlanItem(phase: "暑假",  task: "660题/1000题强化，建错题本，两大板块刷完"),
                PlanItem(phase: "9–11月", task: "近15年真题逐年做，合工大超越卷冲分"),
                PlanItem(phase: "12月",  task: "只看错题，不做新题"),
            ]
        ),
        "english": SubjectData(
            key: "english",
            title: "英语二",
            subtitle: "每天背单词。就这一件事。",
            score: "满分 100 分 · 目标 75+",
            noticeType: "tip",
            noticeText: "英语二比英语一简单：阅读逻辑更直接，作文字数要求更少，完形填空更基础。",
            plan: [
                PlanItem(phase: "3–6月", task: "每天200单词（墨墨背单词），长难句训练"),
                PlanItem(phase: "暑假",  task: "唐迟阅读课+近10年真题阅读精读，每篇逐句分析逻辑"),
                PlanItem(phase: "9–11月", task: "完形/翻译/作文专项，王江涛作文模板背5篇精品"),
                PlanItem(phase: "12月",  task: "每天保持阅读手感，背作文模板"),
            ]
        ),
        "cs408": SubjectData(
            key: "cs408",
            title: "408",
            subtitle: "这是整个考研最重要的部分。",
            score: "满分 150 分 · 目标 120+",
            noticeType: "warn",
            noticeText: "408 是 CS 考研最大挑战，备考时间应占总量 35% 以上。大三课程直接就是408内容。",
            plan: [
                PlanItem(phase: "3–6月", task: "随大三课程，配合王道对应教材，认真上数据结构/操作系统"),
                PlanItem(phase: "暑假",  task: "王道四本书依次精读，每章做完课后题，配合B站王道视频"),
                PlanItem(phase: "9–11月", task: "近10年408真题逐年攻克，总结高频考点"),
                PlanItem(phase: "12月",  task: "错题反复看，重点章节强化"),
            ]
        ),
        "politics": SubjectData(
            key: "politics",
            title: "政治",
            subtitle: "9月再说。现在不用管。",
            score: "满分 100 分 · 目标 70+",
            noticeType: "info",
            noticeText: "9月再开始！现在碰政治是浪费时间，把精力放在数学、英语、408上。",
            plan: [
                PlanItem(phase: "9月",    task: "肖秀荣精讲精练通读，配合腿姐/徐涛视频，做1000题选择"),
                PlanItem(phase: "10–11月", task: "1000题二刷，专项练选择题"),
                PlanItem(phase: "11月底", task: "肖八出版，做选择题"),
                PlanItem(phase: "12月",   task: "肖四出版，全力背大题答案"),
            ]
        ),
    ]
    
    // ── 备考资料 ────────────────────────────────────────────
    static let resources: [ResourceItem] = [
        ResourceItem(subject: "数学", type: "视频", name: "汤家凤数学二基础/强化班", where: "B站免费", note: "数学二专项，讲解清晰"),
        ResourceItem(subject: "数学", type: "习题", name: "张宇1000题 / 李永乐660题", where: "纸质书", note: "强化阶段必刷，选一本主刷"),
        ResourceItem(subject: "英语", type: "APP",  name: "墨墨背单词", where: "手机APP", note: "艾宾浩斯算法，每天200词"),
        ResourceItem(subject: "英语", type: "视频", name: "唐迟阅读方法论", where: "B站免费", note: "掌握出题逻辑，阅读分数关键"),
        ResourceItem(subject: "英语", type: "书籍", name: "王江涛高分作文", where: "纸质书", note: "背5篇精品模板"),
        ResourceItem(subject: "408",  type: "教材", name: "王道考研四本教材", where: "纸质书", note: "数据结构、操作系统、组成原理、计算机网络"),
        ResourceItem(subject: "408",  type: "视频", name: "王道考研B站视频课", where: "B站免费", note: "官方出品，四门完整视频"),
        ResourceItem(subject: "政治", type: "教材", name: "肖秀荣精讲精练+1000题", where: "纸质书", note: "9月购买"),
        ResourceItem(subject: "政治", type: "视频", name: "腿姐考研政治", where: "B站", note: "选择题技巧，冲刺必看"),
        ResourceItem(subject: "复试", type: "刷题", name: "LeetCode", where: "leetcode.cn", note: "暑假开始，每天1-2题"),
        ResourceItem(subject: "复试", type: "书籍", name: "剑指Offer（第二版）", where: "纸质书", note: "复试上机前必刷完"),
    ]
}

// ── 数据结构定义 ──────────────────────────────────────────────

struct KBMeta {
    let target, school, major: String
    let examDate: Date
    let currentPhase: String
}

struct StatItem: Identifiable {
    let id = UUID()
    let number, label, color: String
}

struct SubjectWeight: Identifiable {
    let id = UUID()
    let name: String
    let percent: Int
    let colorName: String
}

struct TimelineEntry: Identifiable {
    let id = UUID()
    let period, title: String
    let isCurrent: Bool
    let tasks: [String]
}

struct ECNUYear: Identifiable {
    let id = UUID()
    let year: String
    let line, entered, admitted: Int
    let min, avg, max: Int?
}

enum ECNUMajorTier { case primary, secondary, safe }

struct ECNUMajor: Identifiable {
    let id = UUID()
    let code, name, college, note: String
    let tier: ECNUMajorTier
}

struct SchoolTier: Identifiable {
    let id = UUID()
    let tier, emoji: String
    let schools: [SchoolItem]
}

struct SchoolItem: Identifiable {
    let id = UUID()
    let name, tag, city, note: String
}

struct SubjectData {
    let key, title, subtitle, score: String
    let noticeType, noticeText: String
    let plan: [PlanItem]
}

struct PlanItem: Identifiable {
    let id = UUID()
    let phase, task: String
}

struct ResourceItem: Identifiable {
    let id = UUID()
    let subject, type, name, where, note: String
}
```

---

## 第九步：GLM AI 助手 `GLMService.swift`

```swift
import Foundation

// ============================================================
// GLM API 配置 — 修改 apiKey
// ============================================================
struct GLMConfig {
    static let apiKey   = "YOUR_GLM_API_KEY_HERE"  // ← 替换
    static let model    = "glm-4-plus"              // glm-4-plus / glm-4-air / glm-4-flash
    static let apiURL   = URL(string: "https://open.bigmodel.cn/api/paas/v4/chat/completions")!
    static let maxCtx   = 20  // 发送给 API 的最大历史消息数
    
    static let systemPrompt = """
    你是一位专业的考研备考助手，专门帮助备考华东师范大学计算机技术专硕（085404）的学生。

    用户背景：安徽师范大学计算机专业大三学生，目标2026年12月考研，报考华东师范大学085404计算机技术全日制专硕。

    初试科目：政治、英语二、数学二、408（计算机学科专业基础）。
    复试：上机编程（Python/C++/Java，2.5小时）+ 专业口试 + 英语口试，500分制。

    你擅长：
    · 408专业课（数据结构、操作系统、计算机组成原理、计算机网络）
    · 数学二（高等数学、线性代数，不含概率论）
    · 英语二备考策略
    · 政治备考规划（9月后开始）
    · 华东师范大学复试准备和上机编程
    · 备考心态疏导和日程规划

    回答风格：简洁直接，像懂行的学长。专业问题给清晰步骤和例子。中文回答，代码用代码块。
    """
}

// GLM API 请求/响应结构（兼容 OpenAI 格式）
struct GLMRequest: Codable {
    let model: String
    let messages: [GLMMessage]
    let temperature: Double
    let maxTokens: Int
    
    enum CodingKeys: String, CodingKey {
        case model, messages, temperature
        case maxTokens = "max_tokens"
    }
}

struct GLMMessage: Codable {
    let role: String
    let content: String
}

struct GLMResponse: Codable {
    let choices: [GLMChoice]
}

struct GLMChoice: Codable {
    let message: GLMMessage
}

// 服务层
actor GLMService {
    static let shared = GLMService()
    
    func send(history: [ChatMessage]) async throws -> String {
        var messages: [GLMMessage] = [
            GLMMessage(role: "system", content: GLMConfig.systemPrompt)
        ]
        
        // 取最近 N 条作为上下文
        let contextMessages = history
            .filter { $0.role == "user" || $0.role == "assistant" }
            .suffix(GLMConfig.maxCtx)
            .map { GLMMessage(role: $0.role, content: $0.content) }
        
        messages.append(contentsOf: contextMessages)
        
        let body = GLMRequest(
            model: GLMConfig.model,
            messages: messages,
            temperature: 0.7,
            maxTokens: 2000
        )
        
        var request = URLRequest(url: GLMConfig.apiURL)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(GLMConfig.apiKey)", forHTTPHeaderField: "Authorization")
        request.httpBody = try JSONEncoder().encode(body)
        request.timeoutInterval = 60
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            let statusCode = (response as? HTTPURLResponse)?.statusCode ?? -1
            throw GLMError.apiError("HTTP \(statusCode)")
        }
        
        let decoded = try JSONDecoder().decode(GLMResponse.self, from: data)
        guard let content = decoded.choices.first?.message.content else {
            throw GLMError.emptyResponse
        }
        
        return content
    }
}

enum GLMError: LocalizedError {
    case apiError(String)
    case emptyResponse
    
    var errorDescription: String? {
        switch self {
        case .apiError(let msg): return "API 请求失败：\(msg)"
        case .emptyResponse:     return "收到空响应，请重试"
        }
    }
}
```

---

## 第十步：AI 助手视图 `AssistantView.swift`

```swift
import SwiftUI
import SwiftData

struct AssistantView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \ChatSession.updatedAt, order: .reverse) private var sessions: [ChatSession]
    
    @State private var selectedSession: ChatSession?
    @State private var inputText = ""
    @State private var isLoading = false
    @State private var scrollProxy: ScrollViewProxy?
    
    let quickPrompts = [
        ("二叉树遍历", "数据结构中二叉树的遍历方式有哪些？帮我梳理一下"),
        ("数学二范围", "数学二和数学一的区别是什么？我需要掌握哪些内容？"),
        ("复试上机",   "华东师范大学085404复试上机考什么？怎么准备？"),
        ("每日规划",   "现在大三下学期，距离考试还有9个月，每天怎么安排比较好？"),
        ("英语二重点", "英语二备考重点是什么？阅读怎么提分？"),
        ("备考心态",   "我最近备考很焦虑，感觉复习没有效果，怎么办？"),
    ]
    
    var body: some View {
        HStack(spacing: 0) {
            // 左侧历史面板
            ChatHistoryPanel(
                sessions: sessions,
                selectedSession: $selectedSession,
                onNew: createNewSession,
                onDelete: deleteSession,
                onExport: exportHistory
            )
            .frame(width: 210)
            
            Divider()
                .background(Color.white.opacity(0.08))
            
            // 右侧对话区
            VStack(spacing: 0) {
                // 顶部标题栏
                chatTopBar
                
                Divider().background(Color.white.opacity(0.07))
                
                // 消息列表 or 欢迎屏
                if let session = selectedSession, !session.messages.isEmpty {
                    messageList(session: session)
                } else {
                    welcomeScreen
                }
                
                Divider().background(Color.white.opacity(0.07))
                
                // 输入区
                inputArea
            }
        }
    }
    
    // ── 顶部标题栏
    var chatTopBar: some View {
        HStack {
            Text(selectedSession?.title ?? "考研助手")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.white)
            
            Spacer()
            
            // 模型标识
            HStack(spacing: 4) {
                Circle()
                    .fill(Color.accentGreen)
                    .frame(width: 6, height: 6)
                    .shadow(color: .accentGreen, radius: 3)
                Text(GLMConfig.model.uppercased())
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.accentGreen)
                    .tracking(1)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(
                Capsule()
                    .fill(Color.accentGreen.opacity(0.12))
                    .overlay(Capsule().strokeBorder(Color.accentGreen.opacity(0.25), lineWidth: 0.6))
            )
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 14)
    }
    
    // ── 欢迎屏
    var welcomeScreen: some View {
        ScrollView {
            VStack(spacing: 32) {
                Spacer(minLength: 60)
                
                // 图标
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [Color.accentPurple.opacity(0.3), .clear],
                                center: .center, startRadius: 0, endRadius: 50
                            )
                        )
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: "sparkles")
                        .font(.system(size: 32, weight: .medium))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.accent, .accentPurple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
                
                VStack(spacing: 8) {
                    Text("考研助手")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundStyle(.white)
                    Text("408、数学、英语、复试、心态——都可以问。")
                        .font(.system(size: 14))
                        .foregroundStyle(.textSecondary)
                }
                
                // 快捷问题
                LazyVGrid(columns: [.init(.flexible()), .init(.flexible()), .init(.flexible())], spacing: 10) {
                    ForEach(quickPrompts, id: \.0) { prompt in
                        QuickPromptButton(title: prompt.0) {
                            inputText = prompt.1
                            sendMessage()
                        }
                    }
                }
                .padding(.horizontal, 40)
                
                Spacer(minLength: 40)
            }
        }
    }
    
    // ── 消息列表
    func messageList(session: ChatSession) -> some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(session.messages.sorted(by: { $0.createdAt < $1.createdAt })) { msg in
                        MessageBubble(message: msg)
                            .id(msg.id)
                    }
                    
                    if isLoading {
                        TypingIndicator()
                            .id("typing")
                    }
                }
                .padding(24)
            }
            .onAppear {
                scrollToBottom(proxy: proxy, session: session)
            }
            .onChange(of: session.messages.count) {
                scrollToBottom(proxy: proxy, session: session)
            }
            .onChange(of: isLoading) {
                if isLoading {
                    withAnimation { proxy.scrollTo("typing", anchor: .bottom) }
                }
            }
        }
    }
    
    func scrollToBottom(proxy: ScrollViewProxy, session: ChatSession) {
        if isLoading {
            withAnimation(.easeOut(duration: 0.3)) { proxy.scrollTo("typing", anchor: .bottom) }
        } else if let last = session.messages.sorted(by: { $0.createdAt < $1.createdAt }).last {
            withAnimation(.easeOut(duration: 0.3)) { proxy.scrollTo(last.id, anchor: .bottom) }
        }
    }
    
    // ── 输入区
    var inputArea: some View {
        VStack(spacing: 8) {
            HStack(alignment: .bottom, spacing: 10) {
                // 文本框
                ZStack(alignment: .topLeading) {
                    if inputText.isEmpty {
                        Text("问任何关于考研的问题…")
                            .font(.system(size: 14))
                            .foregroundStyle(.textTertiary)
                            .padding(.horizontal, 14)
                            .padding(.top, 10)
                    }
                    TextEditor(text: $inputText)
                        .font(.system(size: 14))
                        .foregroundStyle(.white)
                        .scrollContentBackground(.hidden)
                        .background(.clear)
                        .frame(minHeight: 38, maxHeight: 120)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .onSubmit { sendMessage() }
                }
                .background {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(.regularMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .strokeBorder(Color.white.opacity(0.13), lineWidth: 0.6)
                        )
                }
                
                // 发送按钮
                Button(action: sendMessage) {
                    Image(systemName: isLoading ? "stop.fill" : "arrow.up")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 36, height: 36)
                        .background(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(inputText.isEmpty && !isLoading
                                    ? Color.white.opacity(0.1)
                                    : LinearGradient(colors: [.accent, Color(red:0,green:0.4,blue:0.9)],
                                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                        )
                        .shadow(color: .accent.opacity(0.4), radius: inputText.isEmpty ? 0 : 8)
                }
                .buttonStyle(.plain)
                .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading)
                .keyboardShortcut(.return, modifiers: [])
                .animation(.spring(response: 0.3), value: inputText.isEmpty)
            }
            
            Text("⌘ + Return 发送 · Return 换行")
                .font(.system(size: 10))
                .foregroundStyle(.textTertiary)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
    }
    
    // ── 逻辑函数
    
    func createNewSession() {
        let session = ChatSession(title: "新对话")
        context.insert(session)
        try? context.save()
        selectedSession = session
    }
    
    func deleteSession(_ session: ChatSession) {
        if selectedSession?.id == session.id { selectedSession = nil }
        context.delete(session)
        try? context.save()
    }
    
    func exportHistory() {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        
        struct ExportSession: Codable {
            let id: String
            let title: String
            let createdAt: Date
            let messages: [ExportMessage]
        }
        struct ExportMessage: Codable {
            let role, content: String
            let createdAt: Date
        }
        
        let exportData = sessions.map { s in
            ExportSession(
                id: s.id.uuidString,
                title: s.title,
                createdAt: s.createdAt,
                messages: s.messages
                    .sorted { $0.createdAt < $1.createdAt }
                    .map { ExportMessage(role: $0.role, content: $0.content, createdAt: $0.createdAt) }
            )
        }
        
        guard let data = try? encoder.encode(exportData) else { return }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let filename = "考研助手对话记录_\(formatter.string(from: Date())).json"
        
        let panel = NSSavePanel()
        panel.nameFieldStringValue = filename
        panel.allowedContentTypes = [.json]
        panel.begin { response in
            if response == .OK, let url = panel.url {
                try? data.write(to: url)
            }
        }
    }
    
    func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !isLoading else { return }
        
        // 确保有当前会话
        if selectedSession == nil { createNewSession() }
        guard let session = selectedSession else { return }
        
        // 清空输入框
        inputText = ""
        
        // 插入用户消息
        let userMsg = ChatMessage(role: "user", content: text)
        userMsg.session = session
        context.insert(userMsg)
        
        // 自动命名会话（第一条）
        if session.userMessageCount == 1 {
            session.title = text.count > 18 ? String(text.prefix(18)) + "…" : text
        }
        session.updatedAt = Date()
        try? context.save()
        
        // 调用 API
        isLoading = true
        let history = session.messages.sorted { $0.createdAt < $1.createdAt }
        
        Task {
            do {
                let reply = try await GLMService.shared.send(history: history)
                await MainActor.run {
                    let assistantMsg = ChatMessage(role: "assistant", content: reply)
                    assistantMsg.session = session
                    context.insert(assistantMsg)
                    session.updatedAt = Date()
                    try? context.save()
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    let errMsg = ChatMessage(role: "error", content: "请求失败：\(error.localizedDescription)")
                    errMsg.session = session
                    context.insert(errMsg)
                    try? context.save()
                    isLoading = false
                }
            }
        }
    }
}

// ── 快捷问题按钮
struct QuickPromptButton: View {
    let title: String
    let action: () -> Void
    @State private var isHovered = false
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13))
                .foregroundStyle(isHovered ? .white : .textSecondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity)
                .background {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(isHovered ? Color.accent.opacity(0.2) : Color.white.opacity(0.06))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .strokeBorder(
                                    isHovered ? Color.accent.opacity(0.4) : Color.white.opacity(0.1),
                                    lineWidth: 0.6
                                )
                        )
                }
                .scaleEffect(isHovered ? 1.02 : 1.0)
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isHovered)
    }
}

// ── 打字指示器
struct TypingIndicator: View {
    @State private var phase = 0.0
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 12) {
            // AI 头像
            Image(systemName: "sparkles")
                .font(.system(size: 11))
                .foregroundStyle(.accentPurple)
                .frame(width: 28, height: 28)
                .background(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(Color.accentPurple.opacity(0.15))
                        .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .strokeBorder(Color.accentPurple.opacity(0.25), lineWidth: 0.6))
                )
            
            HStack(spacing: 5) {
                ForEach(0..<3) { i in
                    Circle()
                        .fill(Color.white.opacity(0.4))
                        .frame(width: 6, height: 6)
                        .offset(y: phase == Double(i) ? -4 : 0)
                        .animation(
                            .easeInOut(duration: 0.4).repeatForever().delay(Double(i) * 0.15),
                            value: phase
                        )
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(.regularMaterial)
                    .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.1), lineWidth: 0.6))
            }
            
            Spacer()
        }
        .onAppear { phase = 2.0 }
    }
}
```

---

## 第十一步：消息气泡 `MessageBubble.swift`

```swift
import SwiftUI

struct MessageBubble: View {
    let message: ChatMessage
    
    var isUser: Bool { message.role == "user" }
    var isError: Bool { message.role == "error" }
    
    var bubbleColor: Color {
        if isError { return .accentRed.opacity(0.15) }
        if isUser  { return .accent.opacity(0.22) }
        return .clear
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            if isUser { Spacer(minLength: 60) }
            
            if !isUser {
                // AI 头像
                Image(systemName: "sparkles")
                    .font(.system(size: 11))
                    .foregroundStyle(.accentPurple)
                    .frame(width: 28, height: 28)
                    .background(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(Color.accentPurple.opacity(0.15))
                            .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .strokeBorder(Color.accentPurple.opacity(0.25), lineWidth: 0.6))
                    )
                    .padding(.top, 2)
            }
            
            // 气泡
            Group {
                if isUser {
                    Text(message.content)
                        .font(.system(size: 14))
                        .foregroundStyle(.white)
                        .textSelection(.enabled)
                } else {
                    // Markdown 渲染（使用 Text 的 markdown 支持）
                    Text(LocalizedStringKey(message.content))
                        .font(.system(size: 14))
                        .foregroundStyle(isError ? Color.accentRed.opacity(0.9) : Color.white.opacity(0.88))
                        .textSelection(.enabled)
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 11)
            .background {
                if isUser {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.accent.opacity(0.22))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .strokeBorder(Color.accent.opacity(0.3), lineWidth: 0.6)
                        )
                } else if isError {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.accentRed.opacity(0.1))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .strokeBorder(Color.accentRed.opacity(0.25), lineWidth: 0.6)
                        )
                } else {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(.regularMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .strokeBorder(Color.white.opacity(0.1), lineWidth: 0.6)
                        )
                }
            }
            .shadow(color: .black.opacity(0.15), radius: 6, y: 2)
            
            if isUser {
                // 用户头像
                Text("你")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.accent)
                    .frame(width: 28, height: 28)
                    .background(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(Color.accent.opacity(0.15))
                            .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .strokeBorder(Color.accent.opacity(0.3), lineWidth: 0.6))
                    )
                    .padding(.top, 2)
            }
            
            if !isUser { Spacer(minLength: 60) }
        }
        .transition(.asymmetric(
            insertion: .opacity.combined(with: .move(edge: isUser ? .trailing : .leading)),
            removal: .opacity
        ))
    }
}
```

---

## 第十二步：执行顺序

请**严格按以下顺序**执行，每步完成后确认编译通过再继续：

```
1. 创建 Xcode 项目（Product Name: KaoyanKB，SwiftUI，SwiftData）
2. 创建 Extensions/Color+App.swift
3. 创建 Extensions/View+Glass.swift
4. 修改 KaoyanKBApp.swift（添加 windowStyle、preferredColorScheme、modelContainer）
5. 创建 Data/SeedData.swift（所有静态数据和数据结构）
6. 创建 Models/（Note、ChatSession、ChatMessage、Todo、KnowledgePoint）
7. 创建 Services/GLMService.swift（记得替换 apiKey）
8. 创建 Components/（GlassCard、StatBox、NoticeView）
9. 创建 Views/Sidebar/SidebarView.swift
10. 创建 ContentView.swift（NavigationSplitView + MeshGradientBackground）
11. 创建 Views/Home/HomeView.swift
12. 创建 Views/Timeline/TimelineView.swift
13. 创建 Views/Schools/（ECNUView、SchoolListView）
14. 创建 Views/Subjects/SubjectView.swift（通用模板，复用于四科）
15. 创建 Views/Interview/InterviewView.swift
16. 创建 Views/Resources/ResourcesView.swift
17. 创建 Views/Assistant/（AssistantView、ChatHistoryPanel、MessageBubble）
18. 编译运行，确认全部页面可以切换、AI 助手可以发送消息
```

---

## 第十三步：注意事项

**关键点：**
- `GLMConfig.apiKey` 替换为真实 Key，不要提交到 Git
- `preferredColorScheme(.dark)` 强制深色，所有颜色基于深色模式设计
- `.windowStyle(.hiddenTitleBar)` 要配合 `.ignoresSafeArea()` 使用
- SwiftData 的 `@Query` 必须在 `View` 内使用，不能在 Service 层
- `MeshGradient` 仅 macOS 15+ 可用，低版本用 `LinearGradient` fallback
- GLM API 是标准 OpenAI 格式，`role` 字段：`system` / `user` / `assistant`
- `NSSavePanel` 用于导出 JSON，需要在 `@MainActor` 上调用

**后续扩展：**
- 添加 `@State` 笔记编辑功能：在 SubjectView 里加 `+` 按钮插入 Note
- iOS 版：新建 iOS target，大部分 SwiftUI 代码直接复用，替换 `NSSavePanel` 为 `ShareLink`
- CloudKit 同步：在 `.modelContainer` 加 `cloudKitDatabase: .automatic`，SwiftData 自动处理

---

*构建目标：macOS 14.0+ · Swift 5.10 · Xcode 16+*
*GLM API 版本：glm-4-plus / glm-4-air / glm-4-flash（均兼容）*
