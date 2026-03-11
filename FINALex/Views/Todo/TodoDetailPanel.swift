//
//  TodoDetailPanel.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import SwiftData
import UniformTypeIdentifiers

struct TodoDetailPanel: View {
    // 传入 nil 表示新建，传入 Todo 表示编辑
    var todo: Todo?
    var isNew: Bool
    var onDismiss: () -> Void

    @Environment(\.modelContext) private var context

    // 编辑状态（从 todo 初始化，或新建时为空）
    @State private var title: String
    @State private var notes: String
    @State private var urlString: String
    @State private var list: String
    @State private var priority: TodoPriority
    @State private var isFlagged: Bool
    @State private var repeatRule: String
    @State private var tags: [String]
    @State private var newTag: String = ""

    // 日期与时间
    @State private var hasDate: Bool
    @State private var dueDate: Date
    @State private var hasTime: Bool
    @State private var isUrgent: Bool

    // 提醒
    @State private var reminderOffset: String  // "none/atTime/5min/1hour/1day"

    // 番茄
    @State private var estimatedPomodoros: Int

    // 附件
    @State private var pendingAttachments: [TodoAttachment] = []  // 新建时暂存
    @State private var isDroppingFiles = false
    @State private var showingFilePicker = false
    @State private var showingImagePicker = false

    // 自动保存
    @State private var saveTask: Task<Void, Never>?

    init(todo: Todo?, isNew: Bool, onDismiss: @escaping () -> Void) {
        self.todo = todo
        self.isNew = isNew
        self.onDismiss = onDismiss

        _title             = State(initialValue: todo?.title ?? "")
        _notes             = State(initialValue: todo?.notes ?? "")
        _urlString         = State(initialValue: todo?.urlString ?? "")
        _list              = State(initialValue: todo?.list ?? "我的列表")
        _priority          = State(initialValue: todo?.priority ?? .none)
        _isFlagged         = State(initialValue: todo?.isFlagged ?? false)
        _repeatRule        = State(initialValue: todo?.repeatRule ?? "never")
        _tags              = State(initialValue: todo?.tags ?? [])
        _hasDate           = State(initialValue: todo?.dueDate != nil)
        _dueDate           = State(initialValue: todo?.dueDate ?? Date())
        _hasTime           = State(initialValue: false)
        _isUrgent          = State(initialValue: false)
        _reminderOffset    = State(initialValue: "none")
        _estimatedPomodoros = State(initialValue: todo?.pomodoroTarget ?? 1)
    }

    var currentAttachments: [TodoAttachment] {
        todo?.attachments ?? pendingAttachments
    }

    var body: some View {
        VStack(spacing: 0) {
            // 顶部工具栏
            HStack {
                Text(isNew ? "新建待办" : (title.isEmpty ? "待办详情" : title))
                    .font(.headline)
                    .foregroundStyle(.primary)

                Spacer()

                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                .help("关闭")
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color(nsColor: .controlBackgroundColor))

            Divider()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    // ── 标题输入
                    titleSection

                    Divider().padding(.horizontal, 20)

                    // ── 备注
                    notesSection

                    // ── URL
                    urlSection

                    Divider().padding(.horizontal, 20)

                    // ── 日期与时间（仿提醒事项）
                    dateTimeSection

                    Divider().padding(.horizontal, 20)

                    // ── 重复
                    repeatSection

                    Divider().padding(.horizontal, 20)

                    // ── 组织（列表/标签/旗标/优先级）
                    organizationSection

                    Divider().padding(.horizontal, 20)

                    // ── 番茄预估
                    pomodoroSection

                    Divider().padding(.horizontal, 20)

                    // ── 附件（核心新功能）
                    attachmentSection

                    Spacer(minLength: 40)
                }
            }

            // 底部按钮栏
            Divider()

            HStack(spacing: 12) {
                Button(action: onDismiss) {
                    Text("取消")
                        .frame(minWidth: 80)
                }
                .buttonStyle(.bordered)
                .keyboardShortcut(.cancelAction)

                Spacer()

                if isNew {
                    Button(action: saveNewTodo) {
                        Text("添加")
                            .frame(minWidth: 80)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .keyboardShortcut(.defaultAction)
                } else {
                    Button(action: {
                        autoSave()
                        onDismiss()
                    }) {
                        Text("完成")
                            .frame(minWidth: 80)
                    }
                    .buttonStyle(.borderedProminent)
                    .keyboardShortcut(.defaultAction)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color(nsColor: .controlBackgroundColor))
        }
        .onDisappear {
            if !isNew { autoSave() }
        }
        // 拖拽文件到面板
        .onDrop(of: [.fileURL], isTargeted: $isDroppingFiles) { providers in
            handleDrop(providers: providers)
            return true
        }
        .overlay {
            if isDroppingFiles {
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(Color.accentColor, style: StrokeStyle(lineWidth: 2, dash: [6]))
                    .background(Color.accentColor.opacity(0.05), in: RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        VStack(spacing: 8) {
                            Image(systemName: "arrow.down.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(Color.accentColor)
                            Text("松开以添加附件")
                                .font(.system(size: 14, weight: .medium))
                        }
                    )
                    .padding(16)
            }
        }
    }

    // ── 标题区
    var titleSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            TextField("标题", text: $title, axis: .vertical)
                .font(.system(size: 17, weight: .semibold))
                .textFieldStyle(.plain)
                .lineLimit(1...3)
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .onChange(of: title) { scheduleSave() }
        }
    }

    // ── 备注区
    var notesSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            TextField("备注", text: $notes, axis: .vertical)
                .font(.system(size: 14))
                .textFieldStyle(.plain)
                .foregroundStyle(.secondary)
                .lineLimit(1...8)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .onChange(of: notes) { scheduleSave() }
        }
    }

    // ── URL
    var urlSection: some View {
        HStack(spacing: 12) {
            Image(systemName: "link")
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
                .frame(width: 20)
            TextField("URL", text: $urlString)
                .font(.system(size: 14))
                .textFieldStyle(.plain)
                .foregroundStyle(urlString.isEmpty ? .secondary : Color.accentColor)
                .onChange(of: urlString) { scheduleSave() }
            if !urlString.isEmpty, let url = URL(string: urlString) {
                Button {
                    NSWorkspace.shared.open(url)
                } label: {
                    Image(systemName: "arrow.up.right.square")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.accentColor)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }

    // ── 日期与时间（完整仿提醒事项）
    var dateTimeSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 日期
            DetailRow(icon: "calendar", label: "日期") {
                Spacer()
                if hasDate {
                    Text(dueDate.formatted(.dateTime.year().month().day()))
                        .font(.system(size: 14))
                        .foregroundStyle(Color.accentColor)
                }
                Toggle("", isOn: $hasDate)
                    .labelsHidden()
                    .onChange(of: hasDate) { scheduleSave() }
            }

            if hasDate {
                // 日期选择器
                DatePicker("", selection: $dueDate, displayedComponents: .date)
                    .labelsHidden()
                    .datePickerStyle(.graphical)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 8)
                    .onChange(of: dueDate) { scheduleSave() }

                // 时间
                DetailRow(icon: "clock", label: "时间") {
                    Spacer()
                    if hasTime {
                        DatePicker("", selection: $dueDate, displayedComponents: .hourAndMinute)
                            .labelsHidden()
                            .frame(width: 90)
                    }
                    Toggle("", isOn: $hasTime)
                        .labelsHidden()
                }

                // 紧急
                DetailRow(icon: "alarm", label: "紧急") {
                    Spacer()
                    if isUrgent {
                        Text("设置闹钟")
                            .font(.system(size: 12))
                            .foregroundStyle(.secondary)
                    }
                    Toggle("", isOn: $isUrgent)
                        .labelsHidden()
                }

                if isUrgent {
                    Text("将此待办标记为紧急以设定闹钟。")
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 52)
                        .padding(.bottom, 8)
                }
            }
        }
    }

    // ── 重复
    var repeatSection: some View {
        DetailRow(icon: "repeat", label: "重复") {
            Spacer()
            Picker("", selection: $repeatRule) {
                Text("永不").tag("never")
                Text("每天").tag("daily")
                Text("每周").tag("weekly")
                Text("每两周").tag("biweekly")
                Text("每月").tag("monthly")
                Text("每年").tag("yearly")
            }
            .labelsHidden()
            .frame(width: 80)
            .onChange(of: repeatRule) { scheduleSave() }
        }
    }

    // ── 提醒
    var reminderSection: some View {
        DetailRow(icon: "bell", label: "提前提醒") {
            Spacer()
            Picker("", selection: $reminderOffset) {
                Text("无").tag("none")
                Text("准时").tag("atTime")
                Text("提前5分钟").tag("5min")
                Text("提前1小时").tag("1hour")
                Text("提前1天").tag("1day")
            }
            .labelsHidden()
            .frame(width: 110)
            .disabled(!hasDate)
        }
    }

    // ── 组织
    var organizationSection: some View {
        VStack(spacing: 0) {
            // 列表
            DetailRow(icon: "tray.fill", label: "列表") {
                Spacer()
                TextField("", text: $list)
                    .font(.system(size: 14))
                    .textFieldStyle(.plain)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 120)
                    .onChange(of: list) { scheduleSave() }
            }

            // 标签
            VStack(alignment: .leading, spacing: 8) {
                DetailRow(icon: "number", label: "标签") {
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(tags, id: \.self) { tag in
                            HStack(spacing: 4) {
                                Text("#\(tag)")
                                    .font(.system(size: 12))
                                Button {
                                    tags.removeAll { $0 == tag }
                                    scheduleSave()
                                } label: {
                                    Image(systemName: "xmark")
                                        .font(.system(size: 9))
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.accentColor.opacity(0.1), in: Capsule())
                            .foregroundStyle(Color.accentColor)
                        }

                        // 添加标签输入框
                        HStack(spacing: 4) {
                            TextField("添加标签", text: $newTag)
                                .font(.system(size: 12))
                                .textFieldStyle(.plain)
                                .frame(width: 70)
                                .onSubmit {
                                    addTag()
                                }
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.primary.opacity(0.06), in: Capsule())
                    }
                    .padding(.horizontal, 52)
                    .padding(.bottom, 8)
                }
            }

            // 旗标
            DetailRow(icon: "flag", label: "旗标") {
                Spacer()
                Toggle("", isOn: $isFlagged)
                    .labelsHidden()
                    .onChange(of: isFlagged) { scheduleSave() }
            }

            // 优先级
            DetailRow(icon: "exclamationmark.3", label: "优先级") {
                Spacer()
                Picker("", selection: $priority) {
                    Text("无").tag(TodoPriority.none)
                    Text("低").tag(TodoPriority.low)
                    Text("中").tag(TodoPriority.medium)
                    Text("高").tag(TodoPriority.high)
                }
                .labelsHidden()
                .onChange(of: priority) { scheduleSave() }
            }
        }
    }

    // ── 番茄预估
    var pomodoroSection: some View {
        DetailRow(icon: "timer", label: "预计番茄数") {
            Spacer()
            Stepper("\(estimatedPomodoros) 🍅", value: $estimatedPomodoros, in: 1...12)
                .onChange(of: estimatedPomodoros) { scheduleSave() }
        }
    }

    // ── 附件（最重要的新功能）
    var attachmentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 标题行 + 添加按钮
            HStack {
                Image(systemName: "paperclip")
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                    .frame(width: 20)
                Text("附件")
                    .font(.system(size: 14))

                Spacer()

                // 添加图片按钮
                Button {
                    showingImagePicker = true
                } label: {
                    Image(systemName: "photo.badge.plus")
                        .font(.system(size: 14))
                        .foregroundStyle(Color.accentColor)
                }
                .buttonStyle(.plain)
                .help("添加图片")

                // 添加文件按钮
                Button {
                    showingFilePicker = true
                } label: {
                    Image(systemName: "doc.badge.plus")
                        .font(.system(size: 14))
                        .foregroundStyle(Color.accentColor)
                }
                .buttonStyle(.plain)
                .help("添加文件")
            }
            .padding(.horizontal, 20)
            .padding(.top, 14)

            // 附件列表
            if currentAttachments.isEmpty {
                // 空状态：拖拽提示
                HStack {
                    Spacer()
                    VStack(spacing: 6) {
                        Image(systemName: "arrow.down.doc")
                            .font(.system(size: 24, weight: .light))
                            .foregroundStyle(.tertiary)
                        Text("拖拽文件或图片到此处")
                            .font(.system(size: 12))
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.vertical, 20)
                    Spacer()
                }
                .background(Color.primary.opacity(0.03), in: RoundedRectangle(cornerRadius: 10))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(
                            Color.primary.opacity(0.1),
                            style: StrokeStyle(lineWidth: 1, dash: [4])
                        )
                )
                .padding(.horizontal, 20)
            } else {
                // 图片预览网格
                let images = currentAttachments.filter { $0.isImage }
                let files  = currentAttachments.filter { !$0.isImage }

                if !images.isEmpty {
                    // 图片网格
                    LazyVGrid(
                        columns: [.init(.flexible()), .init(.flexible()), .init(.flexible())],
                        spacing: 6
                    ) {
                        ForEach(images) { attachment in
                            AttachmentImageThumbnail(attachment: attachment) {
                                removeAttachment(attachment)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }

                if !files.isEmpty {
                    // 文件列表
                    VStack(spacing: 2) {
                        ForEach(files) { attachment in
                            AttachmentFileRow(attachment: attachment) {
                                removeAttachment(attachment)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
        }
        .padding(.bottom, 14)
        // 选择文件
        .fileImporter(
            isPresented: $showingFilePicker,
            allowedContentTypes: [.item],
            allowsMultipleSelection: true
        ) { result in
            if case .success(let urls) = result {
                addFiles(urls: urls)
            }
        }
        // 选择图片
        .fileImporter(
            isPresented: $showingImagePicker,
            allowedContentTypes: [.image],
            allowsMultipleSelection: true
        ) { result in
            if case .success(let urls) = result {
                addFiles(urls: urls)
            }
        }
    }

    // ── 逻辑函数

    func addTag() {
        let tag = newTag.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !tag.isEmpty, !tags.contains(tag) else { return }
        tags.append(tag)
        newTag = ""
        scheduleSave()
    }

    func addFiles(urls: [URL]) {
        for url in urls {
            guard url.startAccessingSecurityScopedResource() else { continue }
            defer { url.stopAccessingSecurityScopedResource() }

            if let attachment = AttachmentService.shared.copyFile(from: url) {
                if isNew {
                    pendingAttachments.append(attachment)
                } else if let todo {
                    attachment.todo = todo
                    context.insert(attachment)
                    todo.attachments.append(attachment)
                    try? context.save()
                }
            }
        }
    }

    func removeAttachment(_ attachment: TodoAttachment) {
        AttachmentService.shared.deleteAttachment(attachment)
        if isNew {
            pendingAttachments.removeAll { $0.id == attachment.id }
        } else {
            context.delete(attachment)
            try? context.save()
        }
    }

    func handleDrop(providers: [NSItemProvider]) {
        for provider in providers {
            _ = provider.loadObject(ofClass: URL.self) { url, _ in
                guard let url else { return }
                DispatchQueue.main.async {
                    self.addFiles(urls: [url])
                }
            }
        }
    }

    func saveNewTodo() {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }

        let newTodo = Todo(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            list: list
        )
        newTodo.notes = notes
        newTodo.urlString = urlString
        newTodo.priorityRaw = priority.rawValue
        newTodo.isFlagged = isFlagged
        newTodo.repeatRule = repeatRule
        newTodo.tags = tags
        newTodo.dueDate = hasDate ? dueDate : nil
        newTodo.pomodoroTarget = estimatedPomodoros

        context.insert(newTodo)

        // 关联暂存的附件
        for attachment in pendingAttachments {
            attachment.todo = newTodo
            context.insert(attachment)
        }
        newTodo.attachments = pendingAttachments

        try? context.save()
        onDismiss()
    }

    // 防抖自动保存（编辑已有 Todo 时）
    func scheduleSave() {
        guard !isNew else { return }
        saveTask?.cancel()
        saveTask = Task {
            try? await Task.sleep(nanoseconds: 500_000_000)  // 0.5秒防抖
            await MainActor.run { autoSave() }
        }
    }

    func autoSave() {
        guard !isNew, let todo else { return }
        todo.title = title
        todo.notes = notes
        todo.urlString = urlString
        todo.list = list
        todo.priorityRaw = priority.rawValue
        todo.isFlagged = isFlagged
        todo.repeatRule = repeatRule
        todo.tags = tags
        todo.dueDate = hasDate ? dueDate : nil
        todo.pomodoroTarget = estimatedPomodoros
        try? context.save()
    }
}

// ── 通用行组件
struct DetailRow<Trailing: View>: View {
    let icon: String
    let label: String
    @ViewBuilder var trailing: () -> Trailing

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
                .frame(width: 20)
            Text(label)
                .font(.system(size: 14))
                .foregroundStyle(.primary)
            trailing()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 11)
    }
}
