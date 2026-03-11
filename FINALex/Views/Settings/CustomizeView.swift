import SwiftUI
import UniformTypeIdentifiers

struct CustomizeView: View {
    @Environment(AppConfigStore.self) private var store
    @State private var selectedSection = 0
    @State private var showingResetAlert = false
    @State private var showingImport = false
    @State private var refreshAnimating = false

    @State private var editingConfig: AppConfig = .default
    @State private var hasUnsavedChanges = false

    var body: some View {
        // 使用 HSplitView 替代嵌套 NavigationSplitView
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
            .frame(minWidth: 400)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("自定义内容")
        .onAppear {
            editingConfig = store.config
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
        .background(Color(nsColor: .controlBackgroundColor))
        .environment(\.defaultMinListRowHeight, 36)
    }

    @ViewBuilder
    var editorArea: some View {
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
        .onChange(of: editingConfig) { hasUnsavedChanges = true }
    }

    var bottomBar: some View {
        HStack(spacing: 12) {
            Menu {
                Button {
                    if let url = store.export() {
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

            if hasUnsavedChanges {
                Label("有未保存的更改", systemImage: "circle.fill")
                    .font(.system(size: 11))
                    .foregroundStyle(.orange)
                    .symbolRenderingMode(.hierarchical)
                    .transition(.opacity)
            }

            Button("保存") {
                store.config = editingConfig
                store.save()
                hasUnsavedChanges = false
            }
            .buttonStyle(.bordered)
            .disabled(!hasUnsavedChanges)

            Button {
                store.config = editingConfig
                store.save()
                hasUnsavedChanges = false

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

// MARK: - ConfigRow Component
struct ConfigRow<Content: View>: View {
    let label: String
    @ViewBuilder let content: () -> Content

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

// MARK: - User Config Editor
struct UserConfigEditor: View {
    @Binding var config: UserConfig

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                Text("基本信息")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "姓名") {
                        TextField("你的名字", text: $config.name)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "当前院校") {
                        TextField("例：安徽师范大学", text: $config.currentSchool)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "专业") {
                        TextField("例：计算机科学与技术", text: $config.major)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "年级") {
                        TextField("例：大三", text: $config.grade)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Text("考试配置")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "考试日期") {
                        DatePicker("", selection: $config.examDate, displayedComponents: .date)
                            .labelsHidden()
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Spacer(minLength: 20)
            }
        }
        .scrollContentBackground(.hidden)
    }
}

// MARK: - School Config Editor
struct SchoolConfigEditor: View {
    @Binding var config: SchoolConfig

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                Text("基本信息")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "院校名称") {
                        TextField("", text: $config.name)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "简称") {
                        TextField("", text: $config.shortName)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "专业代码") {
                        TextField("", text: $config.majorCode)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "专业名称") {
                        TextField("", text: $config.majorName)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "学制") {
                        TextField("", text: $config.duration)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "学费") {
                        TextField("", text: $config.tuition)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "所在地") {
                        TextField("", text: $config.location)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "院校类型") {
                        TextField("", text: $config.category)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Text("历年分数线")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 8) {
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
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                    }
                    Button {
                        config.admissionLines.append(
                            AdmissionLine(year: "202X", scoreLine: 330, enterRetest: 30, admitted: 20)
                        )
                    } label: {
                        Label("添加年份", systemImage: "plus.circle.fill")
                            .foregroundStyle(Color.accentColor)
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Text("考试科目")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 8) {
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
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Spacer(minLength: 20)
            }
        }
        .scrollContentBackground(.hidden)
    }
}

// MARK: - Subjects Config Editor
struct SubjectsConfigEditor: View {
    @Binding var config: SubjectsConfig

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                Text("数学")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "科目名称") {
                        TextField("", text: $config.math.name)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "描述") {
                        TextField("", text: $config.math.description)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Text("英语")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "科目名称") {
                        TextField("", text: $config.english.name)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "描述") {
                        TextField("", text: $config.english.description)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Text("408")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "科目名称") {
                        TextField("", text: $config.cs408.name)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "描述") {
                        TextField("", text: $config.cs408.description)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Text("政治")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "科目名称") {
                        TextField("", text: $config.politics.name)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "描述") {
                        TextField("", text: $config.politics.description)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Spacer(minLength: 20)
            }
        }
        .scrollContentBackground(.hidden)
    }
}

// MARK: - Timeline Config Editor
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
                                .font(.system(size: 12)).foregroundStyle(Color.accentColor)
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
        .listStyle(.sidebar)
        .scrollContentBackground(.hidden)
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

// MARK: - Assistant Config Editor
struct AssistantConfigEditor: View {
    @Binding var config: AssistantConfig

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                Text("系统提示词")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                TextEditor(text: $config.systemPrompt)
                    .font(.system(size: 12, design: .monospaced))
                    .frame(minHeight: 120)
                    .padding(12)
                    .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                    .padding(.horizontal, 20)

                Text("API 配置")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .tracking(0.5)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 6)

                VStack(spacing: 0) {
                    ConfigRow(label: "默认模型") {
                        TextField("", text: $config.defaultModel)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                    Divider().padding(.leading, 20)
                    ConfigRow(label: "API 端点") {
                        TextField("", text: $config.apiEndpoint)
                            .textFieldStyle(.plain)
                            .multilineTextAlignment(.trailing)
                            .truncationMode(.head)
                    }
                }
                .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 20)

                Spacer(minLength: 20)
            }
        }
        .scrollContentBackground(.hidden)
    }
}

// MARK: - Quick Prompts Editor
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
                        Menu {
                            ForEach(availableIcons, id: \.self) { icon in
                                Button { prompt.icon = icon } label: {
                                    Label(icon, systemImage: icon)
                                }
                            }
                        } label: {
                            Image(systemName: prompt.icon)
                                .font(.system(size: 16))
                                .foregroundStyle(Color.accentColor)
                                .frame(width: 32, height: 32)
                                .background(Color.accentColor.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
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
        .listStyle(.sidebar)
        .scrollContentBackground(.hidden)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    prompts.append(QuickPrompt(title: "新提问", icon: "bolt.fill", content: ""))
                } label: { Label("添加", systemImage: "plus") }
            }
        }
    }
}

// MARK: - Color Extension
extension Color {
    static func forName(_ name: String) -> Color {
        switch name {
        case "blue":   return .blue
        case "orange": return .orange
        case "red":    return .red
        case "green":  return .green
        case "purple": return .purple
        case "yellow": return .yellow
        default:       return Color.accentColor
        }
    }
}
