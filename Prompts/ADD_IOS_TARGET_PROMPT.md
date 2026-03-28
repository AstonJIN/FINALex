# iOS 版本适配
# 基于现有 macOS KaoyanKB 项目，快速生成 iOS 版
# Claude Code 执行指令

---

## 目标

在现有 Xcode 项目中新增 iOS target，
与 macOS target 共享：Models、Services、大部分 Views
iOS 专属部分：导航结构、输入交互、平台适配

---

## Step 1：新增 iOS Target

在 Xcode → File → New → Target → iOS App
- Target 名称：KaoyanKB-iOS
- Bundle ID：com.yourname.KaoyanKB.iOS
- Interface：SwiftUI
- Language：Swift

---

## Step 2：共享文件设置

以下目录/文件，在 File Inspector 里勾选同时属于 macOS 和 iOS 两个 target：

✅ 完全共享（无需修改）：
- Models/（所有 SwiftData 模型）
- Services/GLMService.swift
- Services/CalendarService.swift
- Services/PomodoroService.swift
- Data/SeedData.swift
- Extensions/

⚠️ 需要条件编译的文件：
- Views/Notes/RichTextEditor.swift（NSTextView → iOS 用 UITextView）
- Services/AttachmentService.swift（NSWorkspace → iOS 用 UIDocumentPickerViewController）
- Views/Notes/FormatToolbar.swift（部分 AppKit API）

❌ macOS 专属，iOS 不共享：
- 任何直接用 NSPanel、NSWindow、NSOpenPanel 的代码

---

## Step 3：条件编译处理

在需要平台区分的地方，用 `#if os(macOS)` / `#if os(iOS)` 隔离：

```swift
// RichTextEditor.swift 改造示例
#if os(macOS)
import AppKit

struct RichTextEditor: NSViewRepresentable {
    // 现有的 NSTextView 实现，保持不变
}

#else
import UIKit

struct RichTextEditor: UIViewRepresentable {
    @Binding var attributedText: NSAttributedString
    var onTextChange: (NSAttributedString) -> Void
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        textView.isEditable = true
        textView.font = UIFont.systemFont(ofSize: 16)
        textView.backgroundColor = .clear
        textView.textContainerInset = UIEdgeInsets(top: 12, left: 8, bottom: 12, right: 8)
        return textView
    }
    
    func updateUIView(_ textView: UITextView, context: Context) {
        if textView.attributedText != attributedText {
            textView.attributedText = attributedText
        }
    }
    
    func makeCoordinator() -> Coordinator { Coordinator(self) }
    
    class Coordinator: NSObject, UITextViewDelegate {
        var parent: RichTextEditor
        init(_ parent: RichTextEditor) { self.parent = parent }
        
        func textViewDidChange(_ textView: UITextView) {
            parent.attributedText = textView.attributedText
            parent.onTextChange(textView.attributedText)
        }
    }
}
#endif
```

---

## Step 4：iOS 主导航（完全新写）

### 新建 `iOS/ContentView_iOS.swift`

iOS 使用 TabView + NavigationStack，而不是 macOS 的 NavigationSplitView：

```swift
import SwiftUI

// iOS App 入口
@main
struct KaoyanKBApp_iOS: App {
    var body: some Scene {
        WindowGroup {
            ContentView_iOS()
        }
    }
}

struct ContentView_iOS: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Tab 1：首页（今日打卡 + 待办 + 倒计时）
            HomeTab()
                .tabItem {
                    Label("首页", systemImage: "house.fill")
                }
                .tag(0)
            
            // Tab 2：备考（科目知识库）
            SubjectsTab()
                .tabItem {
                    Label("备考", systemImage: "book.fill")
                }
                .tag(1)
            
            // Tab 3：工具（笔记+错题+打卡）
            ToolsTab()
                .tabItem {
                    Label("工具", systemImage: "square.grid.2x2.fill")
                }
                .tag(2)
            
            // Tab 4：AI 助手
            AssistantTab()
                .tabItem {
                    Label("AI", systemImage: "sparkles")
                }
                .tag(3)
            
            // Tab 5：我（设置 + ECNU信息）
            ProfileTab()
                .tabItem {
                    Label("我的", systemImage: "person.fill")
                }
                .tag(4)
        }
    }
}
```

---

## Step 5：各 Tab 实现

### HomeTab（首页）

```swift
struct HomeTab: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // 倒计时卡片
                    CountdownCard()
                    
                    // 今日打卡
                    QuickCheckInCard()
                    
                    // 今日待办
                    TodayTodoCard()
                    
                    // 本周进度
                    WeekProgressCard()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .navigationTitle("考研知识库")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}
```

### SubjectsTab（科目）

```swift
struct SubjectsTab: View {
    var body: some View {
        NavigationStack {
            List {
                Section("考试科目") {
                    NavigationLink {
                        MathView_iOS()
                    } label: {
                        SubjectRow(icon: "function", label: "数学二", color: .accentGold)
                    }
                    NavigationLink {
                        EnglishView_iOS()
                    } label: {
                        SubjectRow(icon: "textformat.abc", label: "英语二", color: .accent)
                    }
                    NavigationLink {
                        CS408View_iOS()
                    } label: {
                        SubjectRow(icon: "cpu.fill", label: "408 统考", color: .accentRed)
                    }
                    NavigationLink {
                        PoliticsView_iOS()
                    } label: {
                        SubjectRow(icon: "doc.text.fill", label: "思想政治", color: .accentGreen)
                    }
                }
                
                Section("目标院校") {
                    NavigationLink {
                        ECNUView_iOS()
                    } label: {
                        SubjectRow(icon: "building.columns.fill", label: "华东师范大学", color: .accent)
                    }
                }
            }
            .navigationTitle("备考")
        }
    }
}
```

### ToolsTab（工具）

```swift
struct ToolsTab: View {
    @State private var selectedTool = 0
    
    var body: some View {
        NavigationStack {
            // 使用分段控制器在笔记/错题/打卡之间切换
            VStack(spacing: 0) {
                Picker("", selection: $selectedTool) {
                    Text("笔记").tag(0)
                    Text("错题").tag(1)
                    Text("打卡").tag(2)
                    Text("待办").tag(3)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                
                Divider()
                
                switch selectedTool {
                case 0: NotesView_iOS()
                case 1: WrongAnswerView_iOS()
                case 2: DailyLogView_iOS()
                case 3: TodoView_iOS()
                default: EmptyView()
                }
            }
            .navigationTitle("工具")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
```

### AssistantTab（AI 助手，共享大部分逻辑）

```swift
struct AssistantTab: View {
    // 共享 Sessions 数据，复用 GLMService
    // 但用 iOS 风格的 NavigationStack 而不是 SplitView
    
    @Query(sort: \ChatSession.updatedAt, order: .reverse) private var sessions: [ChatSession]
    @State private var selectedSession: ChatSession?
    
    var body: some View {
        NavigationStack {
            List(sessions) { session in
                NavigationLink(destination: ChatView_iOS(session: session)) {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(session.displayTitle)
                            .font(.system(size: 15))
                        Text(session.updatedAt.formatted(.relative(presentation: .named)))
                            .font(.system(size: 12))
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("AI 助手")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        // 新建对话
                    } label: {
                        Image(systemName: "square.and.pencil")
                    }
                }
            }
        }
    }
}
```

---

## Step 6：iOS 专属 UI 组件

### 倒计时卡片（适配 iOS 大圆角卡片风格）

```swift
struct CountdownCard: View {
    private var daysLeft: Int {
        let target = Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 20))!
        return max(0, Calendar.current.dateComponents([.day], from: Date(), to: target).day ?? 0)
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("距离考研")
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                HStack(alignment: .lastTextBaseline, spacing: 4) {
                    Text("\(daysLeft)")
                        .font(.system(size: 48, weight: .bold, design: .monospaced))
                        .foregroundStyle(.accent)
                    Text("天")
                        .font(.system(size: 20))
                        .foregroundStyle(.secondary)
                }
                Text("2026年12月20日 · 华东师范大学 085404")
                    .font(.system(size: 12))
                    .foregroundStyle(.tertiary)
            }
            Spacer()
            // 环形进度
            CircularProgressView(progress: Double(365 - daysLeft) / 365.0)
                .frame(width: 70, height: 70)
        }
        .padding(20)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

struct CircularProgressView: View {
    let progress: Double
    var body: some View {
        ZStack {
            Circle().stroke(Color.accent.opacity(0.15), lineWidth: 6)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(Color.accent, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(Int(progress * 100))%")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.accent)
        }
    }
}
```

---

## Step 7：Info.plist 权限（iOS）

iOS target 的 Info.plist 需要加：
```
NSCalendarsFullAccessUsageDescription → 同步备考任务到日历
NSPhotoLibraryUsageDescription → 添加图片到笔记
NSCameraUsageDescription → 拍照添加到笔记
NSMicrophoneUsageDescription → 语音输入（可选）
```

---

## Step 8：需要 iOS 重写的视图列表

以下 macOS 视图需要 iOS 专属版本（名称加 `_iOS` 后缀）：

| 视图 | 原因 | iOS 替代方案 |
|------|------|-------------|
| `NotesView.swift` | NSTextView | UITextView wrapped |
| `TodoView.swift` | NavigationSplitView | NavigationStack + List |
| `WrongAnswerView.swift` | 同上 | 同上 |
| `AssistantView.swift` | SplitView | 全屏 NavigationStack |
| `BookshelfView.swift` | NSOpenPanel | `.fileImporter` |
| `FormatToolbar.swift` | AppKit fonts | UIFont + UITextView formatting |

其余视图（MathView、EnglishView、DailyLogView、ECNUView）
基本是 ScrollView + 卡片，可以直接共享，iOS 和 macOS 渲染一致。

---

## 编译检查

- [ ] iOS target 可以独立编译无报错
- [ ] macOS target 不受影响，继续正常编译
- [ ] `#if os(macOS)` 条件编译正确隔离平台专属代码
- [ ] TabView 五个 Tab 均可切换
- [ ] SwiftData modelContainer 在 iOS 上正常读写
- [ ] GLMService 在 iOS 上正常调用 API（注意网络权限）
- [ ] 倒计时卡片显示正确
- [ ] 笔记可以创建和编辑

---

*适用：Xcode 26.3，iOS 18+，与现有 macOS target 共存*
