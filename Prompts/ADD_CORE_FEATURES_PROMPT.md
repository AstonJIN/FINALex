# 新增三个核心功能模块
# Claude Code 执行指令
# 基于现有 KaoyanKB 项目，新增笔记编辑器、错题本、每日打卡

---

## 执行顺序

1. 新增 SwiftData 数据模型（Note 已有，扩展字段；新增 WrongAnswer、DailyLog）
2. 新增三个页面视图
3. 更新侧边栏入口
4. 更新 ContentView 路由
5. 编译确认无错误

---

## 第一步：更新数据模型

### 更新 `Models/Note.swift`

在原有字段基础上新增：

```swift
@Model
class Note {
    var id: UUID
    var subject: String        // "math" / "english" / "cs408" / "politics"
    var module: String         // 子模块，如 "dataStructure" / "os"
    var title: String          // 新增：笔记标题
    var content: String        // Markdown 内容
    var isStarred: Bool
    var createdAt: Date
    var updatedAt: Date
    
    // 新增字段
    var chapter: String        // 章节，如 "第三章：树与二叉树"
    var tags: [String]         // 标签数组，如 ["二叉树", "遍历", "408"]
    
    init(subject: String, module: String = "", title: String = "新笔记", content: String = "") {
        self.id = UUID()
        self.subject = subject
        self.module = module
        self.title = title
        self.content = content
        self.isStarred = false
        self.chapter = ""
        self.tags = []
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}
```

### 新建 `Models/WrongAnswer.swift`

```swift
import SwiftData
import Foundation

enum WrongAnswerReason: String, CaseIterable, Codable {
    case conceptUnclear = "概念不清"
    case careless       = "粗心大意"
    case neverSeen      = "没见过"
    case methodWrong    = "方法错误"
    
    var icon: String {
        switch self {
        case .conceptUnclear: return "book.closed.fill"
        case .careless:       return "eye.slash.fill"
        case .neverSeen:      return "questionmark.circle.fill"
        case .methodWrong:    return "xmark.circle.fill"
        }
    }
    
    var color: String {
        switch self {
        case .conceptUnclear: return "red"
        case .careless:       return "gold"
        case .neverSeen:      return "purple"
        case .methodWrong:    return "orange"
        }
    }
}

enum ReviewStatus: String, CaseIterable, Codable {
    case unreviewed = "未复习"
    case reviewed   = "已复习"
    case mastered   = "已掌握"
    
    var icon: String {
        switch self {
        case .unreviewed: return "circle"
        case .reviewed:   return "checkmark.circle"
        case .mastered:   return "checkmark.circle.fill"
        }
    }
}

@Model
class WrongAnswer {
    var id: UUID
    var subject: String               // "math" / "english" / "cs408" / "politics"
    var module: String                // 子模块
    var questionDesc: String          // 题目描述（文字）
    var myAnswer: String              // 我的错误答案
    var correctAnswer: String         // 正确答案
    var analysis: String              // 解析/错误原因分析
    var reason: String                // WrongAnswerReason.rawValue
    var reviewStatus: String          // ReviewStatus.rawValue
    var sourceBook: String            // 来源，如 "王道数据结构 P.123"
    var createdAt: Date
    var lastReviewedAt: Date?
    
    init(subject: String, module: String = "") {
        self.id = UUID()
        self.subject = subject
        self.module = module
        self.questionDesc = ""
        self.myAnswer = ""
        self.correctAnswer = ""
        self.analysis = ""
        self.reason = WrongAnswerReason.conceptUnclear.rawValue
        self.reviewStatus = ReviewStatus.unreviewed.rawValue
        self.sourceBook = ""
        self.createdAt = Date()
        self.lastReviewedAt = nil
    }
    
    var reasonEnum: WrongAnswerReason {
        WrongAnswerReason(rawValue: reason) ?? .conceptUnclear
    }
    
    var statusEnum: ReviewStatus {
        ReviewStatus(rawValue: reviewStatus) ?? .unreviewed
    }
}
```

### 新建 `Models/DailyLog.swift`

```swift
import SwiftData
import Foundation

@Model
class DailyLog {
    var id: UUID
    var date: Date                    // 日期（只用年月日部分）
    var studyHours: Double            // 学习时长，0.5~12
    var subjects: [String]            // 今天学的科目列表
    var mood: Int                     // 1=疲惫 2=一般 3=专注
    var note: String                  // 可选的一句话备注
    var streak: Int                   // 连续打卡天数（保存时自动计算）
    
    init() {
        self.id = UUID()
        self.date = Calendar.current.startOfDay(for: Date())
        self.studyHours = 4.0
        self.subjects = []
        self.mood = 2
        self.note = ""
        self.streak = 0
    }
    
    var moodEmoji: String {
        switch mood {
        case 1: return "😮‍💨"
        case 3: return "🔥"
        default: return "📖"
        }
    }
    
    var dateString: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "zh_CN")
        f.dateFormat = "M月d日 EEEE"
        return f.string(from: date)
    }
}
```

在 `KaoyanKBApp.swift` 的 `.modelContainer` 里加入新模型：

```swift
.modelContainer(for: [
    Note.self,
    WrongAnswer.self,    // 新增
    DailyLog.self,       // 新增
    ChatSession.self,
    ChatMessage.self,
    Todo.self,
    KnowledgePoint.self,
])
```

---

## 第二步：更新侧边栏

在 `AppPage` enum 新增三个 case：

```swift
case notes       = "notes"
case wrongAnswer = "wrongAnswer"
case dailyLog    = "dailyLog"
```

title / icon / accentColor：
```swift
case .notes:       return ("笔记本", "note.text", Color.accent)
case .wrongAnswer: return ("错题本", "exclamationmark.triangle.fill", Color.accentRed)
case .dailyLog:    return ("每日打卡", "calendar.badge.checkmark", Color.accentGreen)
```

在 `SidebarView` 的 groups 里，"工具"分组改为：
```swift
("工具", [.notes, .wrongAnswer, .dailyLog, .assistant, .bookshelf, .resources]),
```

---

## 第三步：笔记编辑器 `Views/Notes/NotesView.swift`

```swift
import SwiftUI
import SwiftData

struct NotesView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Note.updatedAt, order: .reverse) private var notes: [Note]
    
    @State private var selectedNote: Note?
    @State private var searchText = ""
    @State private var selectedSubject = "全部"
    @State private var showingStarred = false
    
    let subjects = ["全部", "数学二", "英语二", "408", "政治"]
    let subjectKeys = ["all", "math", "english", "cs408", "politics"]
    
    var filteredNotes: [Note] {
        notes.filter { note in
            let subjectMatch = selectedSubject == "全部" || note.subject == subjectKeys[subjects.firstIndex(of: selectedSubject) ?? 0]
            let starMatch = !showingStarred || note.isStarred
            let searchMatch = searchText.isEmpty ||
                note.title.localizedCaseInsensitiveContains(searchText) ||
                note.content.localizedCaseInsensitiveContains(searchText)
            return subjectMatch && starMatch && searchMatch
        }
    }
    
    var body: some View {
        NavigationSplitView {
            // 左侧：笔记列表
            VStack(spacing: 0) {
                // 搜索框
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                        .font(.system(size: 12))
                    TextField("搜索笔记…", text: $searchText)
                        .textFieldStyle(.plain)
                        .font(.system(size: 13))
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 12)
                .padding(.top, 12)
                
                // 科目过滤器
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(subjects, id: \.self) { subject in
                            Button(subject) {
                                selectedSubject = subject
                            }
                            .font(.system(size: 11, weight: .medium))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(
                                selectedSubject == subject
                                    ? Color.accent.opacity(0.2)
                                    : Color.white.opacity(0.06),
                                in: Capsule()
                            )
                            .overlay(
                                Capsule().strokeBorder(
                                    selectedSubject == subject
                                        ? Color.accent.opacity(0.4)
                                        : Color.white.opacity(0.08),
                                    lineWidth: 0.6
                                )
                            )
                            .foregroundStyle(selectedSubject == subject ? .white : .secondary)
                        }
                        
                        // 星标过滤
                        Button {
                            showingStarred.toggle()
                        } label: {
                            Image(systemName: showingStarred ? "star.fill" : "star")
                                .font(.system(size: 11))
                        }
                        .padding(7)
                        .background(
                            showingStarred ? Color.accentGold.opacity(0.2) : Color.white.opacity(0.06),
                            in: Circle()
                        )
                        .foregroundStyle(showingStarred ? Color.accentGold : .secondary)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                }
                
                Divider().background(Color.white.opacity(0.07))
                
                // 笔记列表
                if filteredNotes.isEmpty {
                    VStack(spacing: 12) {
                        Spacer()
                        Image(systemName: "note.text")
                            .font(.system(size: 32))
                            .foregroundStyle(.tertiary)
                        Text(searchText.isEmpty ? "还没有笔记" : "没有找到相关笔记")
                            .font(.system(size: 14))
                            .foregroundStyle(.secondary)
                        Spacer()
                    }
                } else {
                    List(filteredNotes, selection: $selectedNote) { note in
                        NoteListRow(note: note)
                            .tag(note)
                    }
                    .listStyle(.sidebar)
                }
                
                Divider().background(Color.white.opacity(0.07))
                
                // 底部新建按钮
                Button(action: createNote) {
                    Label("新建笔记", systemImage: "square.and.pencil")
                        .font(.system(size: 13, weight: .medium))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.plain)
                .foregroundStyle(.accent)
                .padding(12)
            }
            .navigationSplitViewColumnWidth(min: 200, ideal: 220, max: 260)
            
        } detail: {
            if let note = selectedNote {
                NoteEditorView(note: note)
            } else {
                // 空状态
                VStack(spacing: 16) {
                    Image(systemName: "square.and.pencil")
                        .font(.system(size: 48, weight: .ultraLight))
                        .foregroundStyle(.tertiary)
                    Text("选择一个笔记，或新建一个")
                        .font(.system(size: 15))
                        .foregroundStyle(.secondary)
                    Button("新建笔记", action: createNote)
                        .buttonStyle(.borderedProminent)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
    
    func createNote() {
        let note = Note(subject: "cs408", title: "新笔记")
        context.insert(note)
        try? context.save()
        selectedNote = note
    }
}

// 列表行
struct NoteListRow: View {
    let note: Note
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(note.title.isEmpty ? "无标题" : note.title)
                    .font(.system(size: 13, weight: .medium))
                    .lineLimit(1)
                Spacer()
                if note.isStarred {
                    Image(systemName: "star.fill")
                        .font(.system(size: 10))
                        .foregroundStyle(.accentGold)
                }
            }
            
            Text(note.content.prefix(60).isEmpty ? "空笔记" : String(note.content.prefix(60)))
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            Text(note.updatedAt.formatted(.relative(presentation: .named)))
                .font(.system(size: 10))
                .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 2)
    }
}

// 编辑器
struct NoteEditorView: View {
    @Bindable var note: Note
    @Environment(\.modelContext) private var context
    @State private var isEditingTitle = false
    
    let subjectOptions = [
        ("math", "数学二"), ("english", "英语二"),
        ("cs408", "408"), ("politics", "政治")
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // 顶部工具栏
            HStack(spacing: 12) {
                // 科目选择
                Picker("科目", selection: $note.subject) {
                    ForEach(subjectOptions, id: \.0) { key, label in
                        Text(label).tag(key)
                    }
                }
                .pickerStyle(.menu)
                .font(.system(size: 12))
                
                // 章节输入
                TextField("章节", text: $note.chapter)
                    .font(.system(size: 12))
                    .textFieldStyle(.plain)
                    .frame(width: 160)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 6))
                
                Spacer()
                
                // 星标
                Button {
                    note.isStarred.toggle()
                    note.updatedAt = Date()
                    try? context.save()
                } label: {
                    Image(systemName: note.isStarred ? "star.fill" : "star")
                        .foregroundStyle(note.isStarred ? Color.accentGold : .secondary)
                }
                .buttonStyle(.plain)
                
                // 删除
                Button(role: .destructive) {
                    context.delete(note)
                    try? context.save()
                } label: {
                    Image(systemName: "trash")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 12)
            .background(.bar)
            
            Divider()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // 标题
                    TextField("笔记标题", text: $note.title)
                        .font(.system(size: 26, weight: .bold))
                        .textFieldStyle(.plain)
                        .padding(.horizontal, 32)
                        .padding(.top, 28)
                        .padding(.bottom, 8)
                        .onChange(of: note.title) {
                            note.updatedAt = Date()
                            try? context.save()
                        }
                    
                    // 元信息行
                    HStack(spacing: 12) {
                        Text(note.createdAt.formatted(date: .abbreviated, time: .omitted))
                        if !note.chapter.isEmpty {
                            Text("·")
                            Text(note.chapter)
                        }
                    }
                    .font(.system(size: 12))
                    .foregroundStyle(.tertiary)
                    .padding(.horizontal, 32)
                    .padding(.bottom, 20)
                    
                    Divider().padding(.horizontal, 32).padding(.bottom, 20)
                    
                    // Markdown 内容编辑器
                    TextEditor(text: $note.content)
                        .font(.system(size: 14, design: .monospaced))
                        .scrollContentBackground(.hidden)
                        .background(.clear)
                        .frame(minHeight: 400)
                        .padding(.horizontal, 28)
                        .onChange(of: note.content) {
                            note.updatedAt = Date()
                            try? context.save()
                        }
                }
            }
        }
        .navigationTitle(note.title.isEmpty ? "笔记" : note.title)
        .navigationSubtitle(note.chapter)
    }
}
```

---

## 第四步：错题本 `Views/WrongAnswer/WrongAnswerView.swift`

```swift
import SwiftUI
import SwiftData

struct WrongAnswerView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \WrongAnswer.createdAt, order: .reverse) private var items: [WrongAnswer]
    
    @State private var selectedItem: WrongAnswer?
    @State private var filterSubject = "全部"
    @State private var filterReason: WrongAnswerReason? = nil
    @State private var filterStatus: ReviewStatus? = nil
    @State private var showingAddSheet = false
    
    let subjects = ["全部", "数学二", "英语二", "408", "政治"]
    let subjectKeys = ["all", "math", "english", "cs408", "politics"]
    
    var filtered: [WrongAnswer] {
        items.filter { item in
            let s = filterSubject == "全部" || item.subject == subjectKeys[subjects.firstIndex(of: filterSubject) ?? 0]
            let r = filterReason == nil || item.reason == filterReason?.rawValue
            let st = filterStatus == nil || item.reviewStatus == filterStatus?.rawValue
            return s && r && st
        }
    }
    
    var body: some View {
        NavigationSplitView {
            VStack(spacing: 0) {
                // 统计栏
                HStack(spacing: 0) {
                    WrongStatPill(
                        count: items.filter { $0.reviewStatus == ReviewStatus.unreviewed.rawValue }.count,
                        label: "未复习", color: .accentRed
                    )
                    WrongStatPill(
                        count: items.filter { $0.reviewStatus == ReviewStatus.reviewed.rawValue }.count,
                        label: "已复习", color: .accentGold
                    )
                    WrongStatPill(
                        count: items.filter { $0.reviewStatus == ReviewStatus.mastered.rawValue }.count,
                        label: "已掌握", color: .accentGreen
                    )
                }
                .padding(12)
                
                Divider().background(Color.white.opacity(0.07))
                
                // 过滤器
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(subjects, id: \.self) { s in
                            FilterChip(label: s, isSelected: filterSubject == s) {
                                filterSubject = s
                            }
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }
                
                // 错误原因过滤
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        FilterChip(label: "全部原因", isSelected: filterReason == nil) {
                            filterReason = nil
                        }
                        ForEach(WrongAnswerReason.allCases, id: \.self) { reason in
                            FilterChip(label: reason.rawValue, isSelected: filterReason == reason) {
                                filterReason = reason
                            }
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 8)
                }
                
                Divider().background(Color.white.opacity(0.07))
                
                // 列表
                List(filtered, selection: $selectedItem) { item in
                    WrongAnswerRow(item: item)
                        .tag(item)
                }
                .listStyle(.sidebar)
                
                Divider().background(Color.white.opacity(0.07))
                
                Button(action: { showingAddSheet = true }) {
                    Label("记录错题", systemImage: "plus.circle.fill")
                        .font(.system(size: 13, weight: .medium))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.plain)
                .foregroundStyle(.accentRed)
                .padding(12)
            }
            .navigationSplitViewColumnWidth(min: 220, ideal: 240, max: 280)
            .sheet(isPresented: $showingAddSheet) {
                AddWrongAnswerSheet()
            }
            
        } detail: {
            if let item = selectedItem {
                WrongAnswerDetailView(item: item)
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 48, weight: .ultraLight))
                        .foregroundStyle(.tertiary)
                    Text("选择一道错题查看详情")
                        .foregroundStyle(.secondary)
                    Button("记录新错题") { showingAddSheet = true }
                        .buttonStyle(.borderedProminent)
                        .tint(.accentRed)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
}

struct WrongStatPill: View {
    let count: Int
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 2) {
            Text("\(count)")
                .font(.system(size: 20, weight: .bold, design: .monospaced))
                .foregroundStyle(color)
            Text(label)
                .font(.system(size: 10))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct FilterChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(label, action: action)
            .font(.system(size: 11, weight: .medium))
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(isSelected ? Color.accent.opacity(0.2) : Color.white.opacity(0.06), in: Capsule())
            .overlay(Capsule().strokeBorder(isSelected ? Color.accent.opacity(0.4) : Color.white.opacity(0.08), lineWidth: 0.6))
            .foregroundStyle(isSelected ? .white : .secondary)
            .buttonStyle(.plain)
    }
}

struct WrongAnswerRow: View {
    let item: WrongAnswer
    
    var subjectLabel: String {
        switch item.subject {
        case "math": return "数学"
        case "english": return "英语"
        case "cs408": return "408"
        case "politics": return "政治"
        default: return item.subject
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(subjectLabel)
                    .font(.system(size: 10, weight: .semibold))
                    .padding(.horizontal, 7)
                    .padding(.vertical, 3)
                    .background(Color.accentRed.opacity(0.15), in: Capsule())
                    .foregroundStyle(Color.accentRed)
                
                Spacer()
                
                Image(systemName: item.statusEnum.icon)
                    .font(.system(size: 12))
                    .foregroundStyle(
                        item.statusEnum == .mastered ? Color.accentGreen :
                        item.statusEnum == .reviewed ? Color.accentGold : .secondary
                    )
            }
            
            Text(item.questionDesc.prefix(80).isEmpty ? "（未填写题目）" : String(item.questionDesc.prefix(80)))
                .font(.system(size: 13))
                .lineLimit(2)
            
            HStack {
                Image(systemName: item.reasonEnum.icon)
                    .font(.system(size: 10))
                Text(item.reason)
                    .font(.system(size: 11))
            }
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}

// 错题详情（可编辑）
struct WrongAnswerDetailView: View {
    @Bindable var item: WrongAnswer
    @Environment(\.modelContext) private var context
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // 元信息
                HStack(spacing: 12) {
                    Picker("错误原因", selection: $item.reason) {
                        ForEach(WrongAnswerReason.allCases, id: \.rawValue) { r in
                            Label(r.rawValue, systemImage: r.icon).tag(r.rawValue)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Picker("复习状态", selection: $item.reviewStatus) {
                        ForEach(ReviewStatus.allCases, id: \.rawValue) { s in
                            Label(s.rawValue, systemImage: s.icon).tag(s.rawValue)
                        }
                    }
                    .pickerStyle(.menu)
                    
                    Spacer()
                    
                    Text(item.createdAt.formatted(date: .abbreviated, time: .shortened))
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                }
                .onChange(of: item.reason) { try? context.save() }
                .onChange(of: item.reviewStatus) {
                    item.lastReviewedAt = Date()
                    try? context.save()
                }
                
                Divider()
                
                // 题目
                WrongAnswerSection(title: "题目描述", icon: "doc.text", color: .accent) {
                    TextEditor(text: $item.questionDesc)
                        .frame(minHeight: 80)
                        .font(.system(size: 14))
                        .scrollContentBackground(.hidden)
                        .onChange(of: item.questionDesc) { try? context.save() }
                }
                
                // 我的答案
                WrongAnswerSection(title: "我的错误答案", icon: "xmark.circle", color: .accentRed) {
                    TextEditor(text: $item.myAnswer)
                        .frame(minHeight: 60)
                        .font(.system(size: 14))
                        .scrollContentBackground(.hidden)
                        .onChange(of: item.myAnswer) { try? context.save() }
                }
                
                // 正确答案
                WrongAnswerSection(title: "正确答案", icon: "checkmark.circle", color: .accentGreen) {
                    TextEditor(text: $item.correctAnswer)
                        .frame(minHeight: 60)
                        .font(.system(size: 14))
                        .scrollContentBackground(.hidden)
                        .onChange(of: item.correctAnswer) { try? context.save() }
                }
                
                // 解析
                WrongAnswerSection(title: "错误原因分析", icon: "lightbulb", color: .accentGold) {
                    TextEditor(text: $item.analysis)
                        .frame(minHeight: 80)
                        .font(.system(size: 14))
                        .scrollContentBackground(.hidden)
                        .onChange(of: item.analysis) { try? context.save() }
                }
                
                // 来源
                HStack {
                    Image(systemName: "book")
                        .foregroundStyle(.secondary)
                    TextField("来源（如：王道数据结构 P.123）", text: $item.sourceBook)
                        .font(.system(size: 13))
                        .textFieldStyle(.plain)
                        .onChange(of: item.sourceBook) { try? context.save() }
                }
                .padding(12)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10))
            }
            .padding(32)
        }
    }
}

struct WrongAnswerSection<Content: View>: View {
    let title: String
    let icon: String
    let color: Color
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                    .foregroundStyle(color)
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.7))
            }
            
            content()
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .topLeading)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .strokeBorder(color.opacity(0.2), lineWidth: 0.6)
                )
        }
    }
}

// 新增错题 Sheet
struct AddWrongAnswerSheet: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    @State private var subject = "cs408"
    @State private var questionDesc = ""
    @State private var reason = WrongAnswerReason.conceptUnclear
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("记录错题")
                .font(.system(size: 20, weight: .bold))
                .padding(.top, 8)
            
            Picker("科目", selection: $subject) {
                Text("数学二").tag("math")
                Text("英语二").tag("english")
                Text("408").tag("cs408")
                Text("政治").tag("politics")
            }
            .pickerStyle(.segmented)
            
            Picker("错误原因", selection: $reason) {
                ForEach(WrongAnswerReason.allCases, id: \.self) { r in
                    Text(r.rawValue).tag(r)
                }
            }
            .pickerStyle(.segmented)
            
            VStack(alignment: .leading, spacing: 6) {
                Text("题目简述（可稍后补充）")
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                TextEditor(text: $questionDesc)
                    .frame(height: 100)
                    .padding(10)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10))
                    .scrollContentBackground(.hidden)
            }
            
            Spacer()
            
            HStack {
                Button("取消") { dismiss() }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("保存") {
                    let item = WrongAnswer(subject: subject)
                    item.questionDesc = questionDesc
                    item.reason = reason.rawValue
                    context.insert(item)
                    try? context.save()
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .tint(.accentRed)
                .disabled(questionDesc.isEmpty)
            }
        }
        .padding(28)
        .frame(width: 480, height: 420)
    }
}
```

---

## 第五步：每日打卡 `Views/DailyLog/DailyLogView.swift`

```swift
import SwiftUI
import SwiftData
import Charts

struct DailyLogView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \DailyLog.date, order: .reverse) private var logs: [DailyLog]
    
    @State private var todayLog: DailyLog?
    @State private var studyHours: Double = 4.0
    @State private var selectedSubjects: Set<String> = []
    @State private var mood: Int = 2
    var memo: String = ""
    @State private var memoText = ""
    @State private var isSaved = false
    
    let allSubjects = [
        ("math", "数学二"), ("english", "英语二"),
        ("cs408", "408"), ("politics", "政治")
    ]
    
    var todayDateStr: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "zh_CN")
        f.dateFormat = "M月d日 EEEE"
        return f.string(from: Date())
    }
    
    var streak: Int {
        var count = 0
        var checkDate = Calendar.current.startOfDay(for: Date())
        for _ in 0..<365 {
            if logs.contains(where: {
                Calendar.current.isDate($0.date, inSameDayAs: checkDate)
            }) {
                count += 1
                checkDate = Calendar.current.date(byAdding: .day, value: -1, to: checkDate)!
            } else {
                break
            }
        }
        return count
    }
    
    var last7Days: [DailyLog] {
        let week = (0..<7).compactMap {
            Calendar.current.date(byAdding: .day, value: -$0, to: Date())
        }
        return week.map { day in
            logs.first { Calendar.current.isDate($0.date, inSameDayAs: day) }
                ?? DailyLog()
        }.reversed()
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                
                // ── 今日打卡头部
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("每日打卡")
                            .font(.system(size: 28, weight: .bold))
                        Text(todayDateStr)
                            .font(.system(size: 14))
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    // 连续打卡
                    VStack(alignment: .trailing, spacing: 2) {
                        HStack(spacing: 4) {
                            Image(systemName: "flame.fill")
                                .foregroundStyle(.accentRed)
                            Text("\(streak)")
                                .font(.system(size: 24, weight: .bold, design: .monospaced))
                                .foregroundStyle(.white)
                        }
                        Text("连续打卡天数")
                            .font(.system(size: 11))
                            .foregroundStyle(.secondary)
                    }
                }
                
                // ── 今日记录卡片
                VStack(alignment: .leading, spacing: 20) {
                    // 学习时长
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("今天学了多久")
                                .font(.system(size: 14, weight: .medium))
                            Spacer()
                            Text(String(format: "%.1f 小时", studyHours))
                                .font(.system(size: 20, weight: .bold, design: .monospaced))
                                .foregroundStyle(.accent)
                        }
                        Slider(value: $studyHours, in: 0.5...12, step: 0.5)
                            .tint(.accent)
                    }
                    
                    Divider().background(Color.white.opacity(0.07))
                    
                    // 学习科目
                    VStack(alignment: .leading, spacing: 10) {
                        Text("今天学了什么")
                            .font(.system(size: 14, weight: .medium))
                        HStack(spacing: 10) {
                            ForEach(allSubjects, id: \.0) { key, label in
                                Toggle(label, isOn: Binding(
                                    get: { selectedSubjects.contains(key) },
                                    set: { on in
                                        if on { selectedSubjects.insert(key) }
                                        else { selectedSubjects.remove(key) }
                                    }
                                ))
                                .toggleStyle(.button)
                                .font(.system(size: 13))
                                .tint(.accent)
                            }
                        }
                    }
                    
                    Divider().background(Color.white.opacity(0.07))
                    
                    // 今日状态
                    VStack(alignment: .leading, spacing: 10) {
                        Text("今天的状态")
                            .font(.system(size: 14, weight: .medium))
                        HStack(spacing: 12) {
                            ForEach([(1,"😮‍💨","有点累"), (2,"📖","还不错"), (3,"🔥","很专注")], id: \.0) { val, emoji, desc in
                                Button {
                                    mood = val
                                } label: {
                                    VStack(spacing: 4) {
                                        Text(emoji).font(.system(size: 28))
                                        Text(desc).font(.system(size: 11)).foregroundStyle(.secondary)
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background(
                                        mood == val ? Color.accent.opacity(0.2) : Color.white.opacity(0.05),
                                        in: RoundedRectangle(cornerRadius: 12)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .strokeBorder(mood == val ? Color.accent.opacity(0.4) : Color.white.opacity(0.08), lineWidth: 0.7)
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    
                    Divider().background(Color.white.opacity(0.07))
                    
                    // 备注
                    TextField("一句话备注（可选）", text: $memoText)
                        .textFieldStyle(.plain)
                        .font(.system(size: 14))
                        .padding(12)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10))
                    
                    // 保存按钮
                    Button(action: saveLog) {
                        HStack {
                            Image(systemName: isSaved ? "checkmark.circle.fill" : "calendar.badge.plus")
                            Text(isSaved ? "已打卡 ✓" : "完成今日打卡")
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(isSaved ? .accentGreen : .accent)
                    .disabled(selectedSubjects.isEmpty)
                }
                .padding(24)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.1), lineWidth: 0.6)
                )
                
                // ── 近7天图表
                VStack(alignment: .leading, spacing: 14) {
                    Text("近 7 天")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .tracking(1.2)
                        .textCase(.uppercase)
                    
                    Chart(last7Days.indices, id: \.self) { i in
                        let log = last7Days[i]
                        BarMark(
                            x: .value("日期", i),
                            y: .value("小时", log.studyHours > 0 ? log.studyHours : 0)
                        )
                        .foregroundStyle(
                            LinearGradient(colors: [.accent, .accentPurple], startPoint: .bottom, endPoint: .top)
                        )
                        .cornerRadius(4)
                    }
                    .frame(height: 120)
                    .chartXAxis {
                        AxisMarks(values: .automatic) { value in
                            AxisValueLabel {
                                if let idx = value.as(Int.self) {
                                    let d = Calendar.current.date(byAdding: .day, value: idx - 6, to: Date())!
                                    Text(d.formatted(.dateTime.weekday(.abbreviated)))
                                        .font(.system(size: 10))
                                }
                            }
                        }
                    }
                    .chartYAxis {
                        AxisMarks { value in
                            AxisValueLabel {
                                if let v = value.as(Double.self) {
                                    Text("\(Int(v))h").font(.system(size: 10))
                                }
                            }
                        }
                    }
                }
                .padding(24)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.1), lineWidth: 0.6)
                )
                
                // ── 历史记录列表
                VStack(alignment: .leading, spacing: 10) {
                    Text("历史记录")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .tracking(1.2)
                        .textCase(.uppercase)
                    
                    ForEach(logs.prefix(30)) { log in
                        HStack(spacing: 14) {
                            Text(log.moodEmoji)
                                .font(.system(size: 20))
                            VStack(alignment: .leading, spacing: 2) {
                                Text(log.dateString)
                                    .font(.system(size: 13, weight: .medium))
                                if !log.subjects.isEmpty {
                                    Text(log.subjects.map { s in
                                        switch s {
                                        case "math": return "数学"
                                        case "english": return "英语"
                                        case "cs408": return "408"
                                        case "politics": return "政治"
                                        default: return s
                                        }
                                    }.joined(separator: " · "))
                                    .font(.system(size: 11))
                                    .foregroundStyle(.secondary)
                                }
                            }
                            Spacer()
                            Text(String(format: "%.1fh", log.studyHours))
                                .font(.system(size: 14, weight: .bold, design: .monospaced))
                                .foregroundStyle(.accent)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.white.opacity(0.04), in: RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
            .padding(32)
        }
        .onAppear { loadTodayLog() }
    }
    
    func loadTodayLog() {
        let today = Calendar.current.startOfDay(for: Date())
        if let existing = logs.first(where: { Calendar.current.isDate($0.date, inSameDayAs: today) }) {
            todayLog = existing
            studyHours = existing.studyHours
            selectedSubjects = Set(existing.subjects)
            mood = existing.mood
            memoText = existing.note
            isSaved = true
        }
    }
    
    func saveLog() {
        let today = Calendar.current.startOfDay(for: Date())
        let log = todayLog ?? {
            let newLog = DailyLog()
            context.insert(newLog)
            return newLog
        }()
        
        log.date = today
        log.studyHours = studyHours
        log.subjects = Array(selectedSubjects)
        log.mood = mood
        log.note = memoText
        log.streak = streak
        
        try? context.save()
        todayLog = log
        
        withAnimation(.spring(response: 0.4)) { isSaved = true }
    }
}
```

---

## 第六步：更新 ContentView 路由

```swift
case .notes:       NotesView()
case .wrongAnswer: WrongAnswerView()
case .dailyLog:    DailyLogView()
```

---

## 编译检查

完成后确认：
- [ ] 三个新页面在侧边栏可以正常切换
- [ ] 笔记可以新建、编辑、星标、删除
- [ ] 错题可以新建、填写内容、切换状态
- [ ] 打卡可以记录时长和科目，保存后显示"已打卡 ✓"
- [ ] 近7天图表正常显示
- [ ] 所有 SwiftData 操作无崩溃
