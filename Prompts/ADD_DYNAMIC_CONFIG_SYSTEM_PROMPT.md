# 动态内容自定义系统
# 让用户可以编辑 App 内所有静态数据，保存后一键刷新
# Claude Code 执行指令

---

## 架构概览

```
用户编辑界面（CustomizeView）
    ↓ 保存
AppConfig.json（存 Documents 目录）
    ↓ @Observable AppConfigStore 读取
全局注入（.environment）
    ↓ 所有视图监听
点击「刷新」→ 重新读取 JSON → SwiftUI 自动刷新
```

---

## Step 1：数据模型 `Models/AppConfig.swift`

```swift
import Foundation
import Observation

// 整个 App 的配置结构，100% 可序列化为 JSON
struct AppConfig: Codable {
    
    // ── 基本信息
    var user: UserConfig = .default
    
    // ── 目标院校
    var school: SchoolConfig = .default
    
    // ── 考试科目
    var subjects: SubjectsConfig = .default
    
    // ── 备考时间线
    var timeline: [TimelinePhase] = TimelinePhase.defaults
    
    // ── AI 助手
    var assistant: AssistantConfig = .default
    
    // ── 快捷提问
    var quickPrompts: [QuickPrompt] = QuickPrompt.defaults
    
    static var `default`: AppConfig { AppConfig() }
}

// ── 用户基本信息
struct UserConfig: Codable {
    var name: String = "备考同学"
    var currentSchool: String = "安徽师范大学"
    var major: String = "计算机科学与技术"
    var grade: String = "大三"
    var examDate: Date = {
        Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 20))!
    }()
    
    static var `default`: UserConfig { UserConfig() }
}

// ── 目标院校
struct SchoolConfig: Codable {
    var name: String = "华东师范大学"
    var shortName: String = "ECNU"
    var majorCode: String = "085404"
    var majorName: String = "计算机技术"
    var degree: String = "专业学位硕士"
    var duration: String = "3年"
    var tuition: String = "7.5万元"
    var location: String = "上海市"
    var category: String = "985 / 211 / 双一流"
    var websiteURL: String = "https://cs.ecnu.edu.cn"
    var contactPhone: String = "021-54344721"
    
    // 历年分数线
    var admissionLines: [AdmissionLine] = AdmissionLine.defaults
    
    // 复试信息
    var retest: RetestConfig = .default
    
    // 考试科目
    var examSubjects: [ExamSubject] = ExamSubject.defaults
    
    static var `default`: SchoolConfig { SchoolConfig() }
}

struct AdmissionLine: Codable, Identifiable {
    var id = UUID()
    var year: String
    var scoreLine: Int
    var enterRetest: Int
    var admitted: Int
    var note: String = ""
}

extension AdmissionLine {
    static var defaults: [AdmissionLine] {[
        AdmissionLine(year: "2025", scoreLine: 340, enterRetest: 30, admitted: 21),
        AdmissionLine(year: "2024", scoreLine: 340, enterRetest: 30, admitted: 21),
        AdmissionLine(year: "2023", scoreLine: 333, enterRetest: 26, admitted: 17),
        AdmissionLine(year: "2022", scoreLine: 349, enterRetest: 33, admitted: 22),
    ]}
}

struct RetestConfig: Codable {
    var totalScore: Int = 500
    var passLine: Int = 300
    var components: [RetestComponent] = RetestComponent.defaults
    var initialToRetestRatio: String = "50% : 50%"
    var description: String = "上机编程考试 + 综合口试 + 英语口语"
    
    static var `default`: RetestConfig { RetestConfig() }
}

struct RetestComponent: Codable, Identifiable {
    var id = UUID()
    var name: String
    var baseScore: Int
    var multiplier: Double
    var description: String
}

extension RetestComponent {
    static var defaults: [RetestComponent] {[
        RetestComponent(name: "上机编程", baseScore: 100, multiplier: 2.0, description: "C/C++/Java/Python，2.5小时"),
        RetestComponent(name: "综合口试", baseScore: 100, multiplier: 2.0, description: "专业知识、学习能力、创新能力"),
        RetestComponent(name: "英语口语", baseScore: 100, multiplier: 1.0, description: "专业英文材料翻译+对话"),
    ]}
}

struct ExamSubject: Codable, Identifiable {
    var id = UUID()
    var code: String
    var name: String
    var fullScore: Int
    var targetScore: Int
    var color: String  // "blue" / "green" / "orange" / "red"
}

extension ExamSubject {
    static var defaults: [ExamSubject] {[
        ExamSubject(code: "101", name: "思想政治理论", fullScore: 100, targetScore: 70, color: "red"),
        ExamSubject(code: "204", name: "英语（二）",   fullScore: 100, targetScore: 75, color: "blue"),
        ExamSubject(code: "302", name: "数学（二）",   fullScore: 150, targetScore: 120, color: "orange"),
        ExamSubject(code: "408", name: "计算机学科专业基础", fullScore: 150, targetScore: 105, color: "green"),
    ]}
}

// ── 科目配置
struct SubjectsConfig: Codable {
    var math: SubjectDetail = SubjectDetail.mathDefault
    var english: SubjectDetail = SubjectDetail.englishDefault
    var cs408: SubjectDetail = SubjectDetail.cs408Default
    var politics: SubjectDetail = SubjectDetail.politicsDefault
    
    static var `default`: SubjectsConfig { SubjectsConfig() }
}

struct SubjectDetail: Codable {
    var name: String
    var description: String
    var chapters: [Chapter]
    var books: [BookItem]
    var tips: [String]
}

struct Chapter: Codable, Identifiable {
    var id = UUID()
    var title: String
    var keyPoints: [String]
    var importance: Int  // 1-5星
}

struct BookItem: Codable, Identifiable {
    var id = UUID()
    var title: String
    var author: String
    var phase: String  // "基础" / "强化" / "冲刺"
    var owned: Bool = false  // 是否已有
}

// ── 备考时间线
struct TimelinePhase: Codable, Identifiable {
    var id = UUID()
    var name: String
    var startDate: Date
    var endDate: Date
    var color: String
    var dailyHours: Double
    var tasks: [PhaseTask]
    var milestone: String
}

struct PhaseTask: Codable, Identifiable {
    var id = UUID()
    var subject: String
    var description: String
    var hoursPerDay: Double
}

extension TimelinePhase {
    static var defaults: [TimelinePhase] {
        let cal = Calendar.current
        let y2026 = { (m: Int, d: Int) in
            cal.date(from: DateComponents(year: 2026, month: m, day: d))!
        }
        return [
            TimelinePhase(
                name: "基础期",
                startDate: y2026(3, 10),
                endDate: y2026(6, 30),
                color: "blue",
                dailyHours: 4,
                tasks: [
                    PhaseTask(subject: "数学", description: "同济高数精读，每章课后题", hoursPerDay: 1.5),
                    PhaseTask(subject: "英语", description: "每日200词，精读英二真题阅读", hoursPerDay: 1),
                    PhaseTask(subject: "408", description: "王道数据结构+组原", hoursPerDay: 1.5),
                ],
                milestone: "高数+线代精读完毕，数据结构全部完成"
            ),
            TimelinePhase(
                name: "强化期",
                startDate: y2026(7, 1),
                endDate: y2026(9, 15),
                color: "orange",
                dailyHours: 9,
                tasks: [
                    PhaseTask(subject: "数学", description: "张宇18讲+30讲，真题2015-2022", hoursPerDay: 3.5),
                    PhaseTask(subject: "英语", description: "真题精做，作文模板", hoursPerDay: 1.5),
                    PhaseTask(subject: "408", description: "四科第二轮+王道题", hoursPerDay: 3),
                    PhaseTask(subject: "政治", description: "9月：肖秀荣精讲+1000题", hoursPerDay: 1),
                ],
                milestone: "数学真题均分120+，408真题均分100+"
            ),
            TimelinePhase(
                name: "冲刺期",
                startDate: y2026(9, 16),
                endDate: y2026(12, 10),
                color: "red",
                dailyHours: 10,
                tasks: [
                    PhaseTask(subject: "数学", description: "错题本复习，模拟卷", hoursPerDay: 2.5),
                    PhaseTask(subject: "英语", description: "二刷真题，押题作文", hoursPerDay: 1.5),
                    PhaseTask(subject: "408", description: "真题二刷，手写代码", hoursPerDay: 3),
                    PhaseTask(subject: "政治", description: "1000题错题，肖八肖四", hoursPerDay: 2),
                ],
                milestone: "全科模拟2次，稳定在目标分"
            ),
            TimelinePhase(
                name: "决战期",
                startDate: y2026(12, 11),
                endDate: y2026(12, 19),
                color: "purple",
                dailyHours: 6,
                tasks: [
                    PhaseTask(subject: "全科", description: "只看错题本，不学新内容", hoursPerDay: 4),
                    PhaseTask(subject: "政治", description: "背肖四大题，早晚各一遍", hoursPerDay: 2),
                ],
                milestone: "调整状态，确认考场，早睡早起"
            ),
        ]
    }
}

// ── AI 助手配置
struct AssistantConfig: Codable {
    var systemPrompt: String = """
你是一位专业的考研辅导助手，帮助备考华东师范大学085404计算机技术专硕。
初试科目：政治101、英语二204、数学二302、408计算机联考。
目标分数：370分以上。
"""
    var defaultModel: String = "glm-4-flash"
    var apiEndpoint: String = "https://open.bigmodel.cn/api/paas/v4/chat/completions"
    
    static var `default`: AssistantConfig { AssistantConfig() }
}

// ── 快捷提问
struct QuickPrompt: Codable, Identifiable {
    var id = UUID()
    var title: String
    var icon: String
    var content: String
}

extension QuickPrompt {
    static var defaults: [QuickPrompt] {[
        QuickPrompt(title: "解题辅导", icon: "function", content: "帮我解一道数学二真题："),
        QuickPrompt(title: "408 知识点", icon: "cpu.fill", content: "解释408中的知识点："),
        QuickPrompt(title: "英语写作", icon: "pencil.and.scribble", content: "帮我写一篇考研英语二图表作文，图表内容是："),
        QuickPrompt(title: "备考建议", icon: "calendar.badge.clock", content: "给我制定本周学习计划"),
        QuickPrompt(title: "政治分析", icon: "doc.text.fill", content: "分析这道政治大题的答题要点："),
        QuickPrompt(title: "复试准备", icon: "person.fill.checkmark", content: "ECNU 085404 复试上机考试应该怎么准备？"),
    ]}
}
```

---

## Step 2：配置存储管理 `Services/AppConfigStore.swift`

```swift
import Foundation
import Observation
import SwiftUI

@Observable
class AppConfigStore {
    var config: AppConfig = .default
    var isLoading = false
    var lastSaved: Date? = nil
    
    static let shared = AppConfigStore()
    
    private let configURL: URL = {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("AppConfig.json")
    }()
    
    init() { load() }
    
    // ── 从磁盘读取
    func load() {
        isLoading = true
        defer { isLoading = false }
        
        guard FileManager.default.fileExists(atPath: configURL.path),
              let data = try? Data(contentsOf: configURL),
              let loaded = try? JSONDecoder().decode(AppConfig.self, from: data)
        else {
            // 首次启动，使用默认配置并保存
            save()
            return
        }
        
        withAnimation(.easeInOut(duration: 0.3)) {
            config = loaded
        }
    }
    
    // ── 保存到磁盘
    func save() {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        
        guard let data = try? encoder.encode(config) else { return }
        try? data.write(to: configURL, options: .atomic)
        lastSaved = Date()
    }
    
    // ── 「刷新」按钮触发：重新读取 + 全局通知刷新
    func refresh() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
            load()
        }
    }
    
    // ── 重置为默认值
    func resetToDefaults() {
        config = .default
        save()
    }
    
    // ── 导出配置（分享/备份）
    func export() -> URL? {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        encoder.dateEncodingStrategy = .iso8601
        guard let data = try? encoder.encode(config) else { return nil }
        
        let exportURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("FINALex_config_\(Date().formatted(.dateTime.year().month().day())).json")
        try? data.write(to: exportURL)
        return exportURL
    }
    
    // ── 从外部 JSON 导入
    func importFrom(url: URL) throws {
        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        config = try decoder.decode(AppConfig.self, from: data)
        save()
        refresh()
    }
}
```

---

## Step 3：全局注入 `KaoyanKBApp.swift`

```swift
@main
struct KaoyanKBApp: App {
    @State private var configStore = AppConfigStore.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(configStore)   // 注入全局
        }
        .modelContainer(for: [...])
        .windowStyle(.titleBar)
        .windowToolbarStyle(.unified(showsTitle: true))
    }
}
```

在需要读取配置的视图里：
```swift
@Environment(AppConfigStore.self) private var configStore

// 使用：
Text(configStore.config.school.name)
Text(configStore.config.user.examDate.formatted())
```

---

## Step 4：自定义配置界面 `Views/Settings/CustomizeView.swift`

这是核心编辑界面，用 TabView 分区编辑：

```swift
import SwiftUI

struct CustomizeView: View {
    @Environment(AppConfigStore.self) private var store
    @State private var selectedSection = 0
    @State private var showingResetAlert = false
    @State private var showingImport = false
    @State private var refreshAnimating = false
    
    // 本地编辑副本（避免实时写入影响主界面）
    @State private var editingConfig: AppConfig = .default
    @State private var hasUnsavedChanges = false
    
    var body: some View {
        NavigationSplitView {
            // 左侧：分区导航
            List(selection: $selectedSection) {
                Label("个人信息", systemImage: "person.fill").tag(0)
                Label("目标院校", systemImage: "building.columns.fill").tag(1)
                Label("考试科目", systemImage: "list.bullet.clipboard.fill").tag(2)
                Label("备考时间线", systemImage: "calendar").tag(3)
                Label("AI 助手", systemImage: "sparkles").tag(4)
                Label("快捷提问", systemImage: "bolt.fill").tag(5)
            }
            .navigationSplitViewColumnWidth(180)
            
        } detail: {
            VStack(spacing: 0) {
                // 编辑区
                Group {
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
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .onChange(of: editingConfig) { hasUnsavedChanges = true }
                
                Divider()
                
                // 底部操作栏
                bottomBar
            }
        }
        .navigationSplitViewStyle(.balanced)
        .navigationTitle("自定义内容")
        .onAppear {
            editingConfig = store.config  // 读入当前配置
        }
        .alert("重置为默认值", isPresented: $showingResetAlert) {
            Button("确认重置", role: .destructive) {
                editingConfig = .default
                hasUnsavedChanges = true
            }
            Button("取消", role: .cancel) {}
        } message: {
            Text("将清除所有自定义内容，恢复为出厂默认数据。此操作不可撤销。")
        }
        .fileImporter(isPresented: $showingImport,
                      allowedContentTypes: [.json]) { result in
            if case .success(let url) = result {
                try? store.importFrom(url: url)
                editingConfig = store.config
                hasUnsavedChanges = false
            }
        }
    }
    
    var bottomBar: some View {
        HStack(spacing: 12) {
            // 左侧：重置 + 导入导出
            Menu {
                Button {
                    if let url = store.export() {
                        NSSavePanel().begin { _ in }
                        // 用 NSSavePanel 导出
                        let panel = NSSavePanel()
                        panel.nameFieldStringValue = "FINALex_config.json"
                        panel.allowedContentTypes = [.json]
                        panel.begin { response in
                            if response == .OK, let dest = panel.url {
                                try? FileManager.default.copyItem(at: url, to: dest)
                            }
                        }
                    }
                } label: { Label("导出配置", systemImage: "square.and.arrow.up") }
                
                Button { showingImport = true } label: {
                    Label("导入配置", systemImage: "square.and.arrow.down")
                }
                
                Divider()
                
                Button(role: .destructive) {
                    showingResetAlert = true
                } label: {
                    Label("重置为默认值", systemImage: "arrow.counterclockwise")
                }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
            }
            .menuStyle(.borderlessButton)
            .fixedSize()
            
            Spacer()
            
            // 未保存提示
            if hasUnsavedChanges {
                Label("有未保存的更改", systemImage: "circle.fill")
                    .font(.system(size: 11))
                    .foregroundStyle(.orange)
                    .symbolRenderingMode(.hierarchical)
                    .transition(.opacity)
            }
            
            // 保存按钮
            Button("保存") {
                store.config = editingConfig
                store.save()
                hasUnsavedChanges = false
            }
            .buttonStyle(.bordered)
            .disabled(!hasUnsavedChanges)
            
            // 🔄 保存并刷新（核心按钮）
            Button {
                store.config = editingConfig
                store.save()
                hasUnsavedChanges = false
                
                // 触发刷新动画
                withAnimation(.spring(response: 0.4)) {
                    refreshAnimating = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    store.refresh()
                    refreshAnimating = false
                }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 12, weight: .semibold))
                        .rotationEffect(.degrees(refreshAnimating ? 360 : 0))
                        .animation(
                            refreshAnimating
                                ? .linear(duration: 0.6).repeatCount(1, autoreverses: false)
                                : .default,
                            value: refreshAnimating
                        )
                    Text("保存并刷新")
                        .font(.system(size: 13, weight: .semibold))
                }
            }
            .buttonStyle(.borderedProminent)
            .keyboardShortcut(.return, modifiers: .command)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(.bar)
    }
}
```

---

## Step 5：各分区编辑器

### UserConfigEditor（个人信息）

```swift
struct UserConfigEditor: View {
    @Binding var config: UserConfig
    
    var body: some View {
        Form {
            Section("基本信息") {
                LabeledContent("姓名") {
                    TextField("你的名字", text: $config.name)
                }
                LabeledContent("当前院校") {
                    TextField("例：安徽师范大学", text: $config.currentSchool)
                }
                LabeledContent("专业") {
                    TextField("例：计算机科学与技术", text: $config.major)
                }
                LabeledContent("年级") {
                    TextField("例：大三", text: $config.grade)
                }
            }
            
            Section("考试配置") {
                DatePicker("考试日期", selection: $config.examDate, displayedComponents: .date)
            }
        }
        .formStyle(.grouped)
        .navigationTitle("个人信息")
    }
}
```

### SchoolConfigEditor（目标院校）

```swift
struct SchoolConfigEditor: View {
    @Binding var config: SchoolConfig
    
    var body: some View {
        Form {
            Section("基本信息") {
                LabeledContent("院校名称") { TextField("", text: $config.name) }
                LabeledContent("简称") { TextField("", text: $config.shortName) }
                LabeledContent("专业代码") { TextField("", text: $config.majorCode) }
                LabeledContent("专业名称") { TextField("", text: $config.majorName) }
                LabeledContent("学制") { TextField("", text: $config.duration) }
                LabeledContent("学费") { TextField("", text: $config.tuition) }
                LabeledContent("所在地") { TextField("", text: $config.location) }
                LabeledContent("院校类型") { TextField("", text: $config.category) }
            }
            
            Section("历年分数线") {
                ForEach($config.admissionLines) { $line in
                    HStack(spacing: 12) {
                        TextField("年份", text: $line.year).frame(width: 60)
                        Divider().frame(height: 20)
                        HStack(spacing: 4) {
                            Text("复试线")
                                .font(.system(size: 11)).foregroundStyle(.secondary)
                            TextField("分数", value: $line.scoreLine, format: .number)
                                .frame(width: 50)
                        }
                        HStack(spacing: 4) {
                            Text("进复试")
                                .font(.system(size: 11)).foregroundStyle(.secondary)
                            TextField("人数", value: $line.enterRetest, format: .number)
                                .frame(width: 40)
                        }
                        HStack(spacing: 4) {
                            Text("录取")
                                .font(.system(size: 11)).foregroundStyle(.secondary)
                            TextField("人数", value: $line.admitted, format: .number)
                                .frame(width: 40)
                        }
                        Spacer()
                        Button(role: .destructive) {
                            config.admissionLines.removeAll { $0.id == line.id }
                        } label: {
                            Image(systemName: "minus.circle.fill")
                                .foregroundStyle(.red.opacity(0.7))
                        }
                        .buttonStyle(.plain)
                    }
                }
                Button {
                    config.admissionLines.append(
                        AdmissionLine(year: "202X", scoreLine: 330, enterRetest: 30, admitted: 20)
                    )
                } label: {
                    Label("添加年份", systemImage: "plus.circle.fill")
                        .foregroundStyle(.accent)
                }
                .buttonStyle(.plain)
            }
            
            Section("考试科目") {
                ForEach($config.examSubjects) { $subject in
                    HStack(spacing: 10) {
                        TextField("代码", text: $subject.code).frame(width: 50)
                        TextField("科目名称", text: $subject.name).frame(maxWidth: .infinity)
                        HStack(spacing: 4) {
                            Text("满分")
                                .font(.caption).foregroundStyle(.secondary)
                            TextField("", value: $subject.fullScore, format: .number).frame(width: 44)
                        }
                        HStack(spacing: 4) {
                            Text("目标")
                                .font(.caption).foregroundStyle(.secondary)
                            TextField("", value: $subject.targetScore, format: .number).frame(width: 44)
                        }
                    }
                }
            }
        }
        .formStyle(.grouped)
    }
}
```

### TimelineConfigEditor（时间线）

```swift
struct TimelineConfigEditor: View {
    @Binding var phases: [TimelinePhase]
    @State private var expandedPhase: UUID? = nil
    
    var body: some View {
        List {
            ForEach($phases) { $phase in
                DisclosureGroup(
                    isExpanded: Binding(
                        get: { expandedPhase == phase.id },
                        set: { expandedPhase = $0 ? phase.id : nil }
                    )
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            DatePicker("开始", selection: $phase.startDate, displayedComponents: .date)
                            DatePicker("结束", selection: $phase.endDate, displayedComponents: .date)
                        }
                        
                        HStack {
                            Text("每日目标")
                                .font(.system(size: 12)).foregroundStyle(.secondary)
                            Slider(value: $phase.dailyHours, in: 1...14, step: 0.5)
                            Text("\(phase.dailyHours, specifier: "%.1f")h")
                                .font(.system(size: 12, design: .monospaced))
                                .frame(width: 36)
                        }
                        
                        TextField("阶段目标", text: $phase.milestone)
                            .textFieldStyle(.roundedBorder)
                        
                        // 任务列表
                        ForEach($phase.tasks) { $task in
                            HStack(spacing: 8) {
                                TextField("科目", text: $task.subject).frame(width: 60)
                                TextField("任务描述", text: $task.description)
                                    .textFieldStyle(.roundedBorder)
                                Stepper("\(task.hoursPerDay, specifier: "%.1f")h",
                                        value: $task.hoursPerDay, in: 0.5...8, step: 0.5)
                                    .frame(width: 100)
                                Button(role: .destructive) {
                                    phase.tasks.removeAll { $0.id == task.id }
                                } label: {
                                    Image(systemName: "minus.circle").foregroundStyle(.red)
                                }.buttonStyle(.plain)
                            }
                        }
                        Button {
                            phase.tasks.append(PhaseTask(subject: "科目", description: "任务描述", hoursPerDay: 1))
                        } label: {
                            Label("添加任务", systemImage: "plus")
                                .font(.system(size: 12)).foregroundStyle(.accent)
                        }.buttonStyle(.plain)
                    }
                    .padding(.vertical, 8)
                } label: {
                    HStack {
                        Circle()
                            .fill(Color.forName(phase.color).opacity(0.8))
                            .frame(width: 8, height: 8)
                        Text(phase.name)
                            .font(.system(size: 14, weight: .medium))
                        Spacer()
                        Text("\(phase.startDate.formatted(.dateTime.month().day())) – \(phase.endDate.formatted(.dateTime.month().day()))")
                            .font(.system(size: 11))
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .onMove { phases.move(fromOffsets: $0, toOffset: $1) }
        }
        .listStyle(.inset(alternatesRowBackgrounds: true))
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    phases.append(TimelinePhase(
                        name: "新阶段",
                        startDate: Date(),
                        endDate: Date().addingTimeInterval(86400 * 30),
                        color: "blue",
                        dailyHours: 6,
                        tasks: [],
                        milestone: "阶段目标"
                    ))
                } label: {
                    Label("添加阶段", systemImage: "plus")
                }
            }
        }
    }
}
```

### QuickPromptsEditor（快捷提问）

```swift
struct QuickPromptsEditor: View {
    @Binding var prompts: [QuickPrompt]
    
    let availableIcons = ["function", "cpu.fill", "pencil.and.scribble",
                          "calendar.badge.clock", "doc.text.fill", "person.fill.checkmark",
                          "book.fill", "brain.head.profile", "chart.line.uptrend.xyaxis"]
    
    var body: some View {
        List {
            ForEach($prompts) { $prompt in
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 10) {
                        // 图标选择
                        Menu {
                            ForEach(availableIcons, id: \.self) { icon in
                                Button { prompt.icon = icon } label: {
                                    Label(icon, systemImage: icon)
                                }
                            }
                        } label: {
                            Image(systemName: prompt.icon)
                                .font(.system(size: 16))
                                .foregroundStyle(.accent)
                                .frame(width: 32, height: 32)
                                .background(Color.accent.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
                        }
                        .menuStyle(.borderlessButton).fixedSize()
                        
                        TextField("标题", text: $prompt.title)
                            .font(.system(size: 13, weight: .medium))
                        
                        Spacer()
                        
                        Button(role: .destructive) {
                            prompts.removeAll { $0.id == prompt.id }
                        } label: {
                            Image(systemName: "trash").foregroundStyle(.red.opacity(0.7))
                        }.buttonStyle(.plain)
                    }
                    
                    TextEditor(text: $prompt.content)
                        .font(.system(size: 12))
                        .frame(height: 56)
                        .padding(8)
                        .background(Color.primary.opacity(0.04), in: RoundedRectangle(cornerRadius: 8))
                        .scrollContentBackground(.hidden)
                }
                .padding(.vertical, 6)
            }
            .onMove { prompts.move(fromOffsets: $0, toOffset: $1) }
        }
        .listStyle(.inset(alternatesRowBackgrounds: true))
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    prompts.append(QuickPrompt(title: "新提问", icon: "bolt.fill", content: ""))
                } label: { Label("添加", systemImage: "plus") }
            }
        }
    }
}
```

---

## Step 6：从设置页入口进入

在 `Views/Settings/SettingsView.swift` 添加入口：

```swift
NavigationLink(destination: CustomizeView()) {
    Label("自定义 App 内容", systemImage: "slider.horizontal.3")
}
```

也可以在侧边栏加一个独立的「自定义」入口。

---

## Step 7：现有视图接入配置

把所有硬编码的静态文字替换为 `configStore.config.xxx`。

举例：

```swift
// ECNUView.swift - 之前
Text("华东师范大学")
Text("复试线：340分")

// 之后
@Environment(AppConfigStore.self) private var configStore

Text(configStore.config.school.name)
if let latest = configStore.config.school.admissionLines.first {
    Text("复试线：\(latest.scoreLine)分")
}
```

```swift
// HomeView.swift - 倒计时
let targetDate = configStore.config.user.examDate  // 不再硬编码
```

```swift
// TimelineView.swift - 时间线
ForEach(configStore.config.timeline) { phase in
    TimelinePhaseCard(phase: phase)
}
```

---

## Color 扩展（支持字符串颜色名）

```swift
extension Color {
    static func forName(_ name: String) -> Color {
        switch name {
        case "blue":   return .blue
        case "orange": return .orange
        case "red":    return .red
        case "green":  return .green
        case "purple": return .purple
        case "yellow": return .yellow
        default:       return .accent
        }
    }
}
```

---

## 编译检查清单

- [ ] `AppConfig` 完整编译，所有字段 Codable
- [ ] `AppConfigStore.shared` 首次启动自动创建 AppConfig.json
- [ ] `KaoyanKBApp` 中 `.environment(configStore)` 注入正确
- [ ] `CustomizeView` 双列布局，六个分区可切换
- [ ] 每个 Editor 的表单字段可编辑
- [ ] 分数线支持增删行
- [ ] 时间线支持增删阶段和任务，支持拖拽排序
- [ ] 快捷提问支持增删，图标可选择，支持拖拽排序
- [ ] 「保存并刷新」按钮触发旋转动画 + store.refresh()
- [ ] 刷新后 ECNUView / HomeView / TimelineView 显示更新后的内容
- [ ] 导出 JSON 正常生成文件
- [ ] 导入 JSON 正常替换配置
- [ ] 重置为默认值弹出确认对话框
