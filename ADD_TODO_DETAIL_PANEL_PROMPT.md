# 待办事项：完整添加/编辑面板
# 参照苹果提醒事项，新增附件（文件+图片）功能
# Claude Code 执行指令

---

## 目标效果

右侧滑出详情面板（不是 Sheet），仿苹果提醒事项的侧边详情设计：
- 点击任务行 → 右侧出现详情编辑面板
- 点击 + 按钮 → 右侧出现空白新建面板
- 面板字段完全对应苹果提醒事项 + 附件功能

---

## 第一步：更新 Todo 模型，新增附件支持

### 更新 `Models/Todo.swift`，在现有字段基础上新增：

```swift
// 附件（存储在 App 沙盒里，只保存路径）
var attachments: [TodoAttachment]   // 关联的附件列表

// 重复
var repeatRule: String              // "never/daily/weekly/monthly/yearly"

// 标签
var tags: [String]

// URL
var urlString: String
```

### 新建 `Models/TodoAttachment.swift`

```swift
import SwiftData
import Foundation

enum AttachmentType: String, Codable {
    case image  = "image"
    case file   = "file"
    case photo  = "photo"   // 从相机拍摄（macOS 连续互通摄像头）
}

@Model
class TodoAttachment {
    var id: UUID
    var type: String                  // AttachmentType.rawValue
    var filename: String              // 原始文件名
    var storedPath: String            // 沙盒内存储路径（相对 AppSupport）
    var fileSize: Int64               // 字节数
    var createdAt: Date
    var todo: Todo?
    
    init(filename: String, storedPath: String, type: AttachmentType, fileSize: Int64 = 0) {
        self.id = UUID()
        self.filename = filename
        self.storedPath = storedPath
        self.type = type.rawValue
        self.fileSize = fileSize
        self.createdAt = Date()
    }
    
    var typeEnum: AttachmentType {
        AttachmentType(rawValue: type) ?? .file
    }
    
    var fileExtension: String {
        URL(fileURLWithPath: filename).pathExtension.lowercased()
    }
    
    var isImage: Bool {
        ["jpg", "jpeg", "png", "gif", "webp", "heic", "tiff"].contains(fileExtension)
    }
    
    var fileSizeString: String {
        ByteCountFormatter.string(fromByteCount: fileSize, countStyle: .file)
    }
    
    // 获取完整本地路径
    var localURL: URL? {
        guard let appSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask
        ).first else { return nil }
        return appSupport
            .appendingPathComponent("KaoyanKB/Attachments")
            .appendingPathComponent(storedPath)
    }
}
```

### 新建 `Services/AttachmentService.swift`

```swift
import Foundation
import AppKit

class AttachmentService {
    static let shared = AttachmentService()
    
    private var attachmentsDirectory: URL {
        let appSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask
        ).first!
        let dir = appSupport.appendingPathComponent("KaoyanKB/Attachments")
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }
    
    // 从用户选择的 URL 复制到 App 沙盒
    func copyFile(from sourceURL: URL) -> TodoAttachment? {
        let filename = sourceURL.lastPathComponent
        let uniqueName = "\(UUID().uuidString)_\(filename)"
        let dest = attachmentsDirectory.appendingPathComponent(uniqueName)
        
        do {
            try FileManager.default.copyItem(at: sourceURL, to: dest)
            let attrs = try FileManager.default.attributesOfItem(atPath: dest.path)
            let size = attrs[.size] as? Int64 ?? 0
            
            let isImage = ["jpg","jpeg","png","gif","webp","heic","tiff"]
                .contains(sourceURL.pathExtension.lowercased())
            
            return TodoAttachment(
                filename: filename,
                storedPath: uniqueName,
                type: isImage ? .image : .file,
                fileSize: size
            )
        } catch {
            print("Copy attachment error: \(error)")
            return nil
        }
    }
    
    // 删除附件文件
    func deleteAttachment(_ attachment: TodoAttachment) {
        guard let url = attachment.localURL else { return }
        try? FileManager.default.removeItem(at: url)
    }
    
    // 打开文件（用系统默认 App）
    func openAttachment(_ attachment: TodoAttachment) {
        guard let url = attachment.localURL else { return }
        NSWorkspace.shared.open(url)
    }
    
    // 在 Finder 中显示
    func revealInFinder(_ attachment: TodoAttachment) {
        guard let url = attachment.localURL else { return }
        NSWorkspace.shared.activateFileViewerSelecting([url])
    }
}
```

---

## 第二步：待办主视图改为三栏布局

### 更新 `Views/Todo/TodoView.swift`

把原来的 `NavigationSplitView` 两栏改为三栏，第三栏是详情面板：

```swift
struct TodoView: View {
    // 新增
    @State private var selectedTodo: Todo? = nil
    @State private var isCreatingNew = false
    
    var body: some View {
        NavigationSplitView {
            // 第一栏：分组
            sidebarPanel
                .navigationSplitViewColumnWidth(min: 180, ideal: 200, max: 220)
        } content: {
            // 第二栏：任务列表
            ZStack(alignment: .bottom) {
                todoListArea
                if pomodoro.isRunning { PomodoroFloatingBar(...) }
            }
            .navigationSplitViewColumnWidth(min: 260, ideal: 300, max: 360)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        selectedTodo = nil
                        isCreatingNew = true
                    } label: {
                        Image(systemName: "square.and.pencil")
                    }
                    .help("新建待办 ⌘N")
                    .keyboardShortcut("n", modifiers: .command)
                }
                ToolbarItem {
                    Button {
                        withAnimation { showingCalendar.toggle() }
                    } label: {
                        Image(systemName: showingCalendar ? "list.bullet" : "calendar")
                    }
                }
            }
        } detail: {
            // 第三栏：详情编辑面板
            if isCreatingNew {
                TodoDetailPanel(todo: nil, isNew: true) {
                    isCreatingNew = false
                }
            } else if let todo = selectedTodo {
                TodoDetailPanel(todo: todo, isNew: false) {
                    selectedTodo = nil
                }
                .id(todo.id)  // 切换任务时强制重建
            } else {
                // 空状态
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle")
                        .font(.system(size: 52, weight: .ultraLight))
                        .foregroundStyle(.quaternary)
                    Text("选择一个待办，或新建")
                        .foregroundStyle(.secondary)
                    Button("新建待办 ⌘N") {
                        isCreatingNew = true
                    }
                    .keyboardShortcut("n", modifiers: .command)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        // 点击任务行时，更新 selectedTodo
        // 在 TodoRow 的 onTapGesture 里：selectedTodo = todo
    }
}
```

---

## 第三步：详情编辑面板（核心）

### 新建 `Views/Todo/TodoDetailPanel.swift`

```swift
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
    @State private var subject: String
    @State private var priority: TodoPriority
    @State private var isStarred: Bool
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
        
        _title             = State(initialValue: todo?.text ?? "")
        _notes             = State(initialValue: todo?.notes ?? "")
        _urlString         = State(initialValue: todo?.urlString ?? "")
        _subject           = State(initialValue: todo?.subject ?? "general")
        _priority          = State(initialValue: todo?.priorityEnum ?? .none)
        _isStarred         = State(initialValue: todo?.isStarred ?? false)
        _repeatRule        = State(initialValue: todo?.repeatRule ?? "never")
        _tags              = State(initialValue: todo?.tags ?? [])
        _hasDate           = State(initialValue: todo?.dueDate != nil)
        _dueDate           = State(initialValue: todo?.dueDate ?? Date())
        _hasTime           = State(initialValue: false)
        _isUrgent          = State(initialValue: false)
        _reminderOffset    = State(initialValue: "none")
        _estimatedPomodoros = State(initialValue: todo?.estimatedPomodoros ?? 1)
    }
    
    var currentAttachments: [TodoAttachment] {
        todo?.attachments ?? pendingAttachments
    }
    
    var body: some View {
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
                
                // ── 提醒
                reminderSection
                
                Divider().padding(.horizontal, 20)
                
                // ── 组织（科目/列表/标签/旗标/优先级）
                organizationSection
                
                Divider().padding(.horizontal, 20)
                
                // ── 番茄预估
                pomodoroSection
                
                Divider().padding(.horizontal, 20)
                
                // ── 附件（核心新功能）
                attachmentSection
                
                // 新建时的保存按钮
                if isNew {
                    saveButton
                }
                
                Spacer(minLength: 40)
            }
        }
        .navigationTitle(isNew ? "新建待办" : (title.isEmpty ? "待办详情" : title))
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
                    .strokeBorder(Color.accent, style: StrokeStyle(lineWidth: 2, dash: [6]))
                    .background(Color.accent.opacity(0.05), in: RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        VStack(spacing: 8) {
                            Image(systemName: "arrow.down.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(.accent)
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
                .foregroundStyle(urlString.isEmpty ? .secondary : .accent)
                .onChange(of: urlString) { scheduleSave() }
            if !urlString.isEmpty, let url = URL(string: urlString) {
                Button {
                    NSWorkspace.shared.open(url)
                } label: {
                    Image(systemName: "arrow.up.right.square")
                        .font(.system(size: 12))
                        .foregroundStyle(.accent)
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
                        .foregroundStyle(.accent)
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
            // 科目/列表
            DetailRow(icon: "tray.fill", label: "列表") {
                Spacer()
                Picker("", selection: $subject) {
                    Text("通用").tag("general")
                    Text("数学二").tag("math")
                    Text("英语二").tag("english")
                    Text("408").tag("cs408")
                    Text("政治").tag("politics")
                }
                .labelsHidden()
                .onChange(of: subject) { scheduleSave() }
            }
            
            // 标签
            VStack(alignment: .leading, spacing: 8) {
                DetailRow(icon: "number", label: "标签") {
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                }
                
                if !tags.isEmpty || true {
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
                                .background(Color.accent.opacity(0.1), in: Capsule())
                                .foregroundStyle(.accent)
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
            }
            
            // 旗标
            DetailRow(icon: "flag", label: "旗标") {
                Spacer()
                Toggle("", isOn: $isStarred)
                    .labelsHidden()
                    .onChange(of: isStarred) { scheduleSave() }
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
                        .foregroundStyle(.accent)
                }
                .buttonStyle(.plain)
                .help("添加图片")
                
                // 添加文件按钮
                Button {
                    showingFilePicker = true
                } label: {
                    Image(systemName: "doc.badge.plus")
                        .font(.system(size: 14))
                        .foregroundStyle(.accent)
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
    
    // 保存按钮（只在新建时显示）
    var saveButton: some View {
        Button(action: saveNewTodo) {
            Text("添加")
                .font(.system(size: 15, weight: .semibold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
        }
        .buttonStyle(.borderedProminent)
        .padding(.horizontal, 20)
        .padding(.top, 20)
        .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        .keyboardShortcut(.return, modifiers: .command)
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
            text: title.trimmingCharacters(in: .whitespacesAndNewlines),
            subject: subject
        )
        newTodo.notes = notes
        newTodo.urlString = urlString
        newTodo.priority = priority.rawValue
        newTodo.isStarred = isStarred
        newTodo.repeatRule = repeatRule
        newTodo.tags = tags
        newTodo.dueDate = hasDate ? dueDate : nil
        newTodo.estimatedPomodoros = estimatedPomodoros
        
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
        todo.text = title
        todo.notes = notes
        todo.urlString = urlString
        todo.subject = subject
        todo.priority = priority.rawValue
        todo.isStarred = isStarred
        todo.repeatRule = repeatRule
        todo.tags = tags
        todo.dueDate = hasDate ? dueDate : nil
        todo.estimatedPomodoros = estimatedPomodoros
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
```

---

## 第四步：附件组件

### `Views/Todo/AttachmentImageThumbnail.swift`

```swift
import SwiftUI

struct AttachmentImageThumbnail: View {
    let attachment: TodoAttachment
    let onRemove: () -> Void
    
    @State private var isHovered = false
    @State private var nsImage: NSImage? = nil
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Group {
                if let img = nsImage {
                    Image(nsImage: img)
                        .resizable()
                        .scaledToFill()
                } else {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.primary.opacity(0.05))
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundStyle(.tertiary)
                        )
                }
            }
            .frame(height: 90)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .strokeBorder(Color.primary.opacity(0.1), lineWidth: 0.5)
            )
            .onTapGesture {
                AttachmentService.shared.openAttachment(attachment)
            }
            
            // 删除按钮（hover 时显示）
            if isHovered {
                Button(action: onRemove) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(.white)
                        .shadow(radius: 2)
                }
                .buttonStyle(.plain)
                .padding(4)
                .transition(.opacity)
            }
        }
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
        .onAppear { loadImage() }
        .contextMenu {
            Button("打开") { AttachmentService.shared.openAttachment(attachment) }
            Button("在 Finder 中显示") { AttachmentService.shared.revealInFinder(attachment) }
            Divider()
            Button("删除", role: .destructive, action: onRemove)
        }
    }
    
    func loadImage() {
        guard let url = attachment.localURL else { return }
        Task.detached(priority: .userInitiated) {
            let img = NSImage(contentsOf: url)
            await MainActor.run { nsImage = img }
        }
    }
}
```

### `Views/Todo/AttachmentFileRow.swift`

```swift
import SwiftUI

struct AttachmentFileRow: View {
    let attachment: TodoAttachment
    let onRemove: () -> Void
    
    @State private var isHovered = false
    
    var fileIcon: String {
        switch attachment.fileExtension {
        case "pdf":         return "doc.fill"
        case "docx","doc":  return "doc.text.fill"
        case "xlsx","xls":  return "tablecells.fill"
        case "pptx","ppt":  return "rectangle.stack.fill"
        case "zip","rar":   return "archivebox.fill"
        case "mp4","mov":   return "video.fill"
        case "mp3","m4a":   return "music.note"
        default:            return "doc.fill"
        }
    }
    
    var fileIconColor: Color {
        switch attachment.fileExtension {
        case "pdf":         return .accentRed
        case "docx","doc":  return .accent
        case "xlsx","xls":  return .accentGreen
        case "pptx","ppt":  return .accentRed
        default:            return .secondary
        }
    }
    
    var body: some View {
        HStack(spacing: 10) {
            // 文件图标
            Image(systemName: fileIcon)
                .font(.system(size: 20))
                .foregroundStyle(fileIconColor)
                .frame(width: 28)
            
            // 文件信息
            VStack(alignment: .leading, spacing: 2) {
                Text(attachment.filename)
                    .font(.system(size: 13))
                    .lineLimit(1)
                Text(attachment.fileSizeString)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            // 操作按钮（hover 时）
            if isHovered {
                HStack(spacing: 6) {
                    Button {
                        AttachmentService.shared.openAttachment(attachment)
                    } label: {
                        Image(systemName: "arrow.up.right.square")
                            .font(.system(size: 12))
                            .foregroundStyle(.accent)
                    }
                    .buttonStyle(.plain)
                    .help("打开")
                    
                    Button(action: onRemove) {
                        Image(systemName: "trash")
                            .font(.system(size: 12))
                            .foregroundStyle(.accentRed)
                    }
                    .buttonStyle(.plain)
                    .help("删除")
                }
                .transition(.opacity)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(isHovered ? Color.primary.opacity(0.04) : .clear, in: RoundedRectangle(cornerRadius: 8))
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.12), value: isHovered)
        .contextMenu {
            Button("打开") { AttachmentService.shared.openAttachment(attachment) }
            Button("在 Finder 中显示") { AttachmentService.shared.revealInFinder(attachment) }
            Divider()
            Button("删除", role: .destructive, action: onRemove)
        }
    }
}
```

---

## 第五步：更新 modelContainer

在 `KaoyanKBApp.swift` 的 `.modelContainer` 里加入 `TodoAttachment.self`：

```swift
.modelContainer(for: [
    Note.self,
    WrongAnswer.self,
    DailyLog.self,
    Todo.self,
    TodoAttachment.self,    // 新增
    ChatSession.self,
    ChatMessage.self,
])
```

---

## 编译检查清单

- [ ] `TodoAttachment` 模型已注册到 modelContainer
- [ ] `AttachmentService` 能正确创建 `KaoyanKB/Attachments` 目录
- [ ] 三栏 NavigationSplitView 正常切换
- [ ] 点击任务行 → 右侧详情面板打开，字段正确显示
- [ ] 新建待办 → 所有字段可填写 → 点添加保存成功
- [ ] 开启日期后，日历选择器展开，时间/紧急 toggle 正常
- [ ] 点「添加文件」→ 系统文件选择器弹出 → 选择后出现在附件列表
- [ ] 点「添加图片」→ 图片选择器弹出 → 选择后显示缩略图网格
- [ ] 拖拽文件到面板 → 虚线边框高亮 → 松手后添加到附件
- [ ] 附件右键菜单：打开/在Finder中显示/删除 均正常
- [ ] 编辑已有任务时自动保存（0.5秒防抖），无需按保存按钮

---

*适用版本：Xcode 26.3 · macOS Tahoe 26.2*
