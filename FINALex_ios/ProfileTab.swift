//
//  ProfileTab.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct ProfileTab: View {
    @Environment(AppConfigStore.self) private var store
    @State private var ragStatus = "加载中…"

    var body: some View {
        NavigationStack {
            List {
                // 用户信息头部
                Section {
                    HStack(spacing: 16) {
                        // 头像
                        Circle()
                            .fill(LinearGradient(
                                colors: [Color(hex: "#1a2e1e"), Color(hex: "#2d4a2d")],
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            ))
                            .frame(width: 60, height: 60)
                            .overlay(
                                Text(String(store.config.user.name.prefix(1)))
                                    .font(.title2.bold())
                                    .foregroundStyle(.white)
                            )
                        VStack(alignment: .leading, spacing: 4) {
                            Text(store.config.user.name)
                                .font(.headline)
                            Text(store.config.user.currentSchool)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Text("目标：\(store.config.school.name)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }

                // 数据统计
                Section("备考数据") {
                    NavigationLink(destination: StatsView()) {
                        Label("学习统计", systemImage: "chart.bar.fill")
                    }
                    NavigationLink(destination: iOSDailyLogView()) {
                        Label("打卡记录", systemImage: "calendar.badge.checkmark")
                    }
                }

                // 自定义内容
                Section("个性化") {
                    NavigationLink(destination: iOSCustomizeView()) {
                        Label("自定义 App 内容", systemImage: "slider.horizontal.3")
                    }
                    NavigationLink(destination: iOSSettingsView()) {
                        Label("设置", systemImage: "gearshape.fill")
                    }
                }

                // App 信息
                Section("关于") {
                    LabeledContent("版本", value: "1.0.0")
                    LabeledContent("知识库", value: ragStatus)
                }
            }
            .navigationTitle("我的")
            .navigationBarTitleDisplayMode(.large)
            .task {
                await updateRAGStatus()
            }
        }
    }

    func updateRAGStatus() async {
        let isLoaded = await RAGService.shared.isLoaded
        let totalChunks = await RAGService.shared.totalChunks
        ragStatus = isLoaded ? "\(totalChunks) 个段落" : "加载中…"
    }
}

struct StatsView: View {
    @Query(sort: \Note.createdAt, order: .reverse) private var notes: [Note]
    @Query(sort: \Todo.createdAt, order: .reverse) private var todos: [Todo]
    @Query(sort: \WrongAnswer.createdAt, order: .reverse) private var wrongAnswers: [WrongAnswer]
    @Query(sort: \DailyLog.date, order: .reverse) private var dailyLogs: [DailyLog]

    var body: some View {
        List {
            Section("学习数据") {
                StatRow(label: "笔记总数", value: "\(notes.count)", icon: "note.text", color: .blue)
                StatRow(label: "待办事项", value: "\(todos.count)", icon: "checklist", color: .orange)
                StatRow(label: "错题总数", value: "\(wrongAnswers.count)", icon: "exclamationmark.triangle", color: .red)
                StatRow(label: "打卡天数", value: "\(dailyLogs.count)", icon: "calendar.badge.checkmark", color: .green)
            }

            Section("完成情况") {
                StatRow(
                    label: "已完成待办",
                    value: "\(todos.filter { $0.isCompleted }.count)",
                    icon: "checkmark.circle.fill",
                    color: .green
                )
                StatRow(
                    label: "已掌握错题",
                    value: "\(wrongAnswers.filter { $0.isResolved }.count)",
                    icon: "checkmark.seal.fill",
                    color: .green
                )
            }

            Section("学习时长") {
                let totalMinutes = dailyLogs.reduce(0) { $0 + $1.studyMinutes }
                let hours = totalMinutes / 60
                let minutes = totalMinutes % 60
                StatRow(
                    label: "累计学习",
                    value: "\(hours)h \(minutes)m",
                    icon: "clock.fill",
                    color: .blue
                )
            }
        }
        .navigationTitle("学习统计")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct StatRow: View {
    let label: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(color)
                .frame(width: 32, height: 32)
                .background(color.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))

            Text(label)
                .font(.system(size: 15))

            Spacer()

            Text(value)
                .font(.system(size: 17, weight: .semibold, design: .rounded))
                .foregroundStyle(color)
        }
    }
}

struct iOSSettingsView: View {
    @Environment(AppConfigStore.self) private var store
    @State private var apiKey = ""
    @State private var apiEndpoint = ""
    @State private var modelName = ""
    @State private var notificationsEnabled = true
    @State private var testingConnection = false
    @State private var testResult: String?

    var body: some View {
        Form {
            Section("AI 助手") {
                TextField("API Key", text: $apiKey)
                    .textContentType(.password)
                    .autocorrectionDisabled()

                TextField("API 端点", text: $apiEndpoint)
                    .textContentType(.URL)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)

                TextField("模型名称", text: $modelName)
                    .autocorrectionDisabled()

                HStack {
                    Button("测试连接") {
                        testConnection()
                    }
                    .disabled(testingConnection)

                    if testingConnection {
                        ProgressView()
                            .padding(.leading, 8)
                    }
                }

                if let result = testResult {
                    Text(result)
                        .font(.caption)
                        .foregroundStyle(result.contains("成功") ? .green : .red)
                }
            }

            Section("快速配置") {
                Button("Claude (Anthropic)") {
                    apiEndpoint = "https://api.anthropic.com/v1/messages"
                    modelName = "claude-3-5-sonnet-20241022"
                }
                Button("智谱 AI") {
                    apiEndpoint = "https://open.bigmodel.cn/api/paas/v4/chat/completions"
                    modelName = "glm-4-flash"
                }
                Button("OpenAI") {
                    apiEndpoint = "https://api.openai.com/v1/chat/completions"
                    modelName = "gpt-4"
                }
                Button("DeepSeek") {
                    apiEndpoint = "https://api.deepseek.com/v1/chat/completions"
                    modelName = "deepseek-chat"
                }
            }

            Section("通知") {
                Toggle("启用通知提醒", isOn: $notificationsEnabled)
            }

            Section {
                Button("保存设置") {
                    saveSettings()
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }
        }
        .navigationTitle("设置")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadSettings()
        }
    }

    func loadSettings() {
        apiEndpoint = store.config.assistant.apiEndpoint
        modelName = store.config.assistant.defaultModel
    }

    func saveSettings() {
        store.config.assistant.apiEndpoint = apiEndpoint
        store.config.assistant.defaultModel = modelName
        store.save()
    }

    func testConnection() {
        testingConnection = true
        testResult = nil

        Task {
            do {
                // 简单测试请求
                let service = ChatService()
                let session = ChatSession(title: "测试")
                let _ = try await service.sendMessage("测试", session: session, apiKey: apiKey, apiEndpoint: apiEndpoint, modelName: modelName)
                await MainActor.run {
                    testResult = "✓ 连接成功"
                    testingConnection = false
                }
            } catch {
                await MainActor.run {
                    testResult = "✗ 连接失败：\(error.localizedDescription)"
                    testingConnection = false
                }
            }
        }
    }
}

struct iOSCustomizeView: View {
    @Environment(AppConfigStore.self) private var store
    @State private var editingConfig: AppConfig = .default
    @State private var hasUnsaved = false

    var body: some View {
        List {
            NavigationLink(destination: iOSUserConfigEditor(config: $editingConfig.user)) {
                Label("个人信息", systemImage: "person.fill")
            }
            NavigationLink(destination: iOSSchoolConfigEditor(config: $editingConfig.school)) {
                Label("目标院校", systemImage: "building.columns.fill")
            }
            NavigationLink(destination: iOSTimelineEditor(phases: $editingConfig.timeline)) {
                Label("备考时间线", systemImage: "calendar")
            }
            NavigationLink(destination: iOSAssistantConfigEditor(config: $editingConfig.assistant)) {
                Label("AI 助手", systemImage: "sparkles")
            }
            NavigationLink(destination: iOSQuickPromptsEditor(prompts: $editingConfig.quickPrompts)) {
                Label("快捷提问", systemImage: "bolt.fill")
            }
        }
        .navigationTitle("自定义内容")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("保存并刷新") {
                    store.config = editingConfig
                    store.save()
                    store.refresh()
                    hasUnsaved = false
                }
                .fontWeight(.semibold)
                .disabled(!hasUnsaved)
            }
        }
        .onAppear {
            editingConfig = store.config
        }
        .onChange(of: editingConfig) { _, _ in
            hasUnsaved = true
        }
    }
}

// 占位编辑器视图
struct iOSUserConfigEditor: View {
    @Binding var config: UserConfig

    var body: some View {
        Form {
            TextField("姓名", text: $config.name)
            TextField("当前学校", text: $config.currentSchool)
            TextField("专业", text: $config.major)
            TextField("年级", text: $config.grade)
            DatePicker("考试日期", selection: $config.examDate, displayedComponents: .date)
        }
        .navigationTitle("个人信息")
    }
}

struct iOSSchoolConfigEditor: View {
    @Binding var config: SchoolConfig

    var body: some View {
        Form {
            Section("基本信息") {
                TextField("学校名称", text: $config.name)
                TextField("简称", text: $config.shortName)
                TextField("专业代码", text: $config.majorCode)
                TextField("专业名称", text: $config.majorName)
            }
        }
        .navigationTitle("目标院校")
    }
}

struct iOSTimelineEditor: View {
    @Binding var phases: [TimelinePhase]

    var body: some View {
        List {
            ForEach($phases) { $phase in
                NavigationLink(destination: TimelinePhaseEditor(phase: $phase)) {
                    Text(phase.name)
                }
            }
        }
        .navigationTitle("备考时间线")
    }
}

struct TimelinePhaseEditor: View {
    @Binding var phase: TimelinePhase

    var body: some View {
        Form {
            TextField("阶段名称", text: $phase.name)
            DatePicker("开始日期", selection: $phase.startDate, displayedComponents: .date)
            DatePicker("结束日期", selection: $phase.endDate, displayedComponents: .date)
            TextField("颜色", text: $phase.color)
        }
        .navigationTitle(phase.name)
    }
}

struct iOSAssistantConfigEditor: View {
    @Binding var config: AssistantConfig

    var body: some View {
        Form {
            TextField("API 端点", text: $config.apiEndpoint)
            TextField("默认模型", text: $config.defaultModel)
            Section("系统提示词") {
                TextEditor(text: $config.systemPrompt)
                    .frame(height: 200)
            }
        }
        .navigationTitle("AI 助手")
    }
}

struct iOSQuickPromptsEditor: View {
    @Binding var prompts: [QuickPrompt]

    var body: some View {
        List {
            ForEach($prompts) { $prompt in
                NavigationLink(destination: QuickPromptEditor(prompt: $prompt)) {
                    HStack {
                        Image(systemName: prompt.icon)
                        Text(prompt.title)
                    }
                }
            }
        }
        .navigationTitle("快捷提问")
    }
}

struct QuickPromptEditor: View {
    @Binding var prompt: QuickPrompt

    var body: some View {
        Form {
            TextField("标题", text: $prompt.title)
            TextField("图标", text: $prompt.icon)
            TextEditor(text: $prompt.content)
                .frame(height: 200)
        }
        .navigationTitle("编辑提问")
    }
}

#Preview {
    ProfileTab()
        .modelContainer(sharedModelContainer)
        .environment(AppConfigStore.shared)
}
