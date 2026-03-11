# 待办事项 + 日历功能
# 参照苹果「提醒事项」设计语言，结合番茄钟
# Claude Code 执行指令

---

## 设计参考：苹果提醒事项的核心 UI 逻辑

参照截图中的提醒事项 App：
- 左侧：智能分组（今天/全部/旗标/完成）+ 自定义列表
- 右侧：任务列表，按日期分组显示，点击直接新建
- 顶部：+ 按钮 + 搜索框（浮动在内容上方）
- 任务行：圆形勾选框 + 标题 + 到期时间标签

结合番茄钟：任务可以开启专注计时（25/45/60分钟），计时中显示悬浮倒计时条。

引入日历：任务可以设置截止日期并同步到系统日历，日历视图显示本月任务分布。

---

## 第一步：权限配置

### Info.plist 新增两项权限（在 Xcode Target → Info 里添加）：

```
NSCalendarsFullAccessUsageDescription
值：「考研知识库需要访问日历，以便将备考任务同步到系统日历」

NSRemindersFullAccessUsageDescription  
值：「考研知识库需要访问提醒事项，以便管理备考待办」
```

### Entitlements 新增：
```
com.apple.security.personal-information.calendars  → true
```

---

## 第二步：更新 Todo 数据模型

### 更新 `Models/Todo.swift`

```swift
import SwiftData
import Foundation

enum TodoPriority: Int, CaseIterable, Codable {
    case none   = 0
    case low    = 1
    case medium = 2
    case high   = 3
    
    var label: String {
        switch self {
        case .none:   return "无"
        case .low:    return "低"
        case .medium: return "中"
        case .high:   return "高"
        }
    }
    
    var color: String {
        switch self {
        case .none:   return "secondary"
        case .low:    return "blue"
        case .medium: return "gold"
        case .high:   return "red"
        }
    }
    
    var icon: String {
        switch self {
        case .none:   return "circle"
        case .low:    return "exclamationmark"
        case .medium: return "exclamationmark.2"
        case .high:   return "exclamationmark.3"
        }
    }
}

@Model
class Todo {
    var id: UUID
    var text: String
    var notes: String              // 备注
    var isDone: Bool
    var isStarred: Bool            // 旗标
    var subject: String            // 关联科目 "math/english/cs408/politics/general"
    var priority: Int              // TodoPriority.rawValue
    var dueDate: Date?             // 截止时间
    var reminderDate: Date?        // 提醒时间
    var completedAt: Date?         // 完成时间
    var calendarEventID: String?   // EventKit event ID，同步后保存
    var pomodoroCount: Int         // 已完成的番茄数
    var estimatedPomodoros: Int    // 预计需要几个番茄
    var createdAt: Date
    init(text: String, subject: String = "general") {
        self.id = UUID()
        self.text = text
        self.notes = ""
        self.isDone = false
        self.isStarred = false
        self.subject = subject
        self.priority = TodoPriority.none.rawValue
        self.dueDate = nil
        self.reminderDate = nil
        self.completedAt = nil
        self.calendarEventID = nil
        self.pomodoroCount = 0
        self.estimatedPomodoros = 1
        self.createdAt = Date()
    }
    
    var priorityEnum: TodoPriority {
        TodoPriority(rawValue: priority) ?? .none
    }
    
    var isOverdue: Bool {
        guard let due = dueDate, !isDone else { return false }
        return due < Date()
    }
    
    var isDueToday: Bool {
        guard let due = dueDate else { return false }
        return Calendar.current.isDateInToday(due)
    }
}
```

---

## 第三步：EventKit 服务层

### 新建 `Services/CalendarService.swift`

```swift
import EventKit
import Foundation

@MainActor
class CalendarService: ObservableObject {
    static let shared = CalendarService()
    
    private let eventStore = EKEventStore()
    @Published var authStatus: EKAuthorizationStatus = .notDetermined
    
    // 请求日历完整访问权限
    func requestAccess() async -> Bool {
        do {
            let granted = try await eventStore.requestFullAccessToEvents()
            authStatus = EKEventStore.authorizationStatus(for: .event)
            return granted
        } catch {
            print("Calendar access error: \(error)")
            return false
        }
    }
    
    // 把 Todo 同步到系统日历（创建或更新）
    func syncTodo(_ todo: Todo) async -> String? {
        let status = EKEventStore.authorizationStatus(for: .event)
        guard status == .fullAccess else {
            let granted = await requestAccess()
            guard granted else { return nil }
        }
        
        guard let dueDate = todo.dueDate else { return nil }
        
        // 找或创建「考研备考」日历
        let calendar = findOrCreateKaoyanCalendar()
        
        // 如果已有 event ID，先尝试更新
        if let existingID = todo.calendarEventID,
           let existingEvent = eventStore.event(withIdentifier: existingID) {
            existingEvent.title = todo.text
            existingEvent.startDate = dueDate
            existingEvent.endDate = Calendar.current.date(byAdding: .hour, value: 1, to: dueDate)!
            existingEvent.notes = todo.notes.isEmpty ? nil : todo.notes
            existingEvent.calendar = calendar
            do {
                try eventStore.save(existingEvent, span: .thisEvent)
                return existingID
            } catch {
                print("Update event error: \(error)")
            }
        }
        
        // 创建新 event
        let event = EKEvent(eventStore: eventStore)
        event.title = "📚 \(todo.text)"
        event.startDate = dueDate
        event.endDate = Calendar.current.date(byAdding: .hour, value: 1, to: dueDate)!
        event.notes = todo.notes.isEmpty ? nil : todo.notes
        event.calendar = calendar
        
        // 如果有提醒时间，添加 alarm
        if let reminderDate = todo.reminderDate {
            let offset = reminderDate.timeIntervalSince(dueDate)
            event.addAlarm(EKAlarm(relativeOffset: offset))
        }
        
        do {
            try eventStore.save(event, span: .thisEvent)
            return event.eventIdentifier
        } catch {
            print("Create event error: \(error)")
            return nil
        }
    }
    
    // 删除日历事件
    func deleteEvent(identifier: String) {
        guard let event = eventStore.event(withIdentifier: identifier) else { return }
        try? eventStore.remove(event, span: .thisEvent)
    }
    
    // 获取未来30天的事件
    func fetchUpcomingEvents(days: Int = 30) -> [EKEvent] {
        let start = Date()
        let end = Calendar.current.date(byAdding: .day, value: days, to: start)!
        let predicate = eventStore.predicateForEvents(withStart: start, end: end, calendars: nil)
        return eventStore.events(matching: predicate)
            .sorted { $0.startDate < $1.startDate }
    }
    
    // 找或创建「考研备考」专属日历
    private func findOrCreateKaoyanCalendar() -> EKCalendar {
        if let existing = eventStore.calendars(for: .event)
            .first(where: { $0.title == "考研备考" }) {
            return existing
        }
        
        let calendar = EKCalendar(for: .event, eventStore: eventStore)
        calendar.title = "考研备考"
        calendar.cgColor = CGColor(red: 0.04, green: 0.52, blue: 1.0, alpha: 1.0)
        calendar.source = eventStore.defaultCalendarForNewEvents?.source
            ?? eventStore.sources.first!
        try? eventStore.saveCalendar(calendar, commit: true)
        return calendar
    }
}
```

---

## 第四步：番茄钟服务层

### 新建 `Services/PomodoroService.swift`

```swift
import Foundation
import SwiftUI
import UserNotifications

enum PomodoroState {
    case idle
    case running(todoID: UUID, endTime: Date, duration: Int)
    case paused(todoID: UUID, remaining: TimeInterval, duration: Int)
    case breakTime(endTime: Date)
}

@MainActor
class PomodoroService: ObservableObject {
    static let shared = PomodoroService()
    
    @Published var state: PomodoroState = .idle
    @Published var secondsRemaining: Int = 0
    @Published var currentTodoText: String = ""
    
    private var timer: Timer?
    
    // 可选时长（分钟）
    let durations = [25, 45, 60]
    
    var isRunning: Bool {
        if case .running = state { return true }
        return false
    }
    
    var progress: Double {
        guard case .running(_, let end, let duration) = state else { return 0 }
        let total = Double(duration * 60)
        let elapsed = total - end.timeIntervalSinceNow
        return min(max(elapsed / total, 0), 1)
    }
    
    func start(todo: Todo, duration: Int = 25) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
        
        let endTime = Date().addingTimeInterval(TimeInterval(duration * 60))
        state = .running(todoID: todo.id, endTime: endTime, duration: duration)
        currentTodoText = todo.text
        secondsRemaining = duration * 60
        
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.tick()
            }
        }
    }
    
    func pause() {
        guard case .running(let id, let end, let duration) = state else { return }
        timer?.invalidate()
        let remaining = end.timeIntervalSinceNow
        state = .paused(todoID: id, remaining: remaining, duration: duration)
        secondsRemaining = Int(remaining)
    }
    
    func resume(todo: Todo) {
        guard case .paused(_, let remaining, let duration) = state else { return }
        let endTime = Date().addingTimeInterval(remaining)
        state = .running(todoID: todo.id, endTime: endTime, duration: duration)
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.tick()
            }
        }
    }
    
    func stop() {
        timer?.invalidate()
        state = .idle
        secondsRemaining = 0
        currentTodoText = ""
    }
    
    private func tick() {
        guard case .running(let id, let end, let duration) = state else { return }
        let remaining = Int(end.timeIntervalSinceNow)
        
        if remaining <= 0 {
            // 完成一个番茄
            timer?.invalidate()
            secondsRemaining = 0
            state = .idle
            sendCompletionNotification()
            NotificationCenter.default.post(
                name: .pomodoroCompleted,
                object: id
            )
        } else {
            secondsRemaining = remaining
        }
    }
    
    private func sendCompletionNotification() {
        let content = UNMutableNotificationContent()
        content.title = "🍅 专注完成"
        content.body = currentTodoText.isEmpty ? "一个番茄完成了，休息一下吧" : "「\(currentTodoText)」专注完成，休息一下吧"
        content.sound = .default
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil
        )
        UNUserNotificationCenter.current().add(request)
    }
    
    var formattedTime: String {
        let m = secondsRemaining / 60
        let s = secondsRemaining % 60
        return String(format: "%02d:%02d", m, s)
    }
}

extension Notification.Name {
    static let pomodoroCompleted = Notification.Name("pomodoroCompleted")
}
```

---

## 第五步：待办事项主视图

### 新建 `Views/Todo/TodoView.swift`

```swift
import SwiftUI
import SwiftData

struct TodoView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Todo.createdAt, order: .forward) private var todos: [Todo]
    @StateObject private var calendarService = CalendarService.shared
    @StateObject private var pomodoro = PomodoroService.shared
    
    @State private var selectedGroup = "today"
    @State private var searchText = ""
    @State private var showingCalendar = false
    @State private var newTodoText = ""
    @State private var isAddingTodo = false
    @Namespace private var glassNamespace
    
    // 智能分组
    let smartGroups: [(id: String, label: String, icon: String, color: Color)] = [
        ("today",  "今天",  "calendar",           .accent),
        ("all",    "全部",  "tray.full.fill",      Color(white: 0.5)),
        ("starred","旗标",  "flag.fill",           .accentRed),
        ("done",   "完成",  "checkmark.circle.fill",.accentGreen),
    ]
    
    var groupedTodos: [Todo] {
        let base: [Todo]
        switch selectedGroup {
        case "today":
            base = todos.filter { !$0.isDone && ($0.isDueToday || $0.dueDate == nil) }
        case "starred":
            base = todos.filter { $0.isStarred && !$0.isDone }
        case "done":
            base = todos.filter { $0.isDone }
        default:
            base = todos.filter { !$0.isDone }
        }
        
        if searchText.isEmpty { return base }
        return base.filter { $0.text.localizedCaseInsensitiveContains(searchText) }
    }
    
    var groupCount: (today: Int, all: Int, starred: Int, done: Int) {
        (
            today:   todos.filter { !$0.isDone && $0.isDueToday }.count,
            all:     todos.filter { !$0.isDone }.count,
            starred: todos.filter { $0.isStarred && !$0.isDone }.count,
            done:    todos.filter { $0.isDone }.count
        )
    }
    
    func countFor(_ group: String) -> Int {
        switch group {
        case "today":   return groupCount.today
        case "all":     return groupCount.all
        case "starred": return groupCount.starred
        case "done":    return groupCount.done
        default:        return 0
        }
    }
    
    var body: some View {
        NavigationSplitView {
            sidebarPanel
                .navigationSplitViewColumnWidth(min: 200, ideal: 220, max: 240)
        } detail: {
            ZStack(alignment: .bottom) {
                VStack(spacing: 0) {
                    // 搜索栏（glassEffect 浮动控件）
                    HStack(spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .foregroundStyle(.secondary)
                                .font(.system(size: 12))
                            TextField("搜索", text: $searchText)
                                .textFieldStyle(.plain)
                                .font(.system(size: 13))
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .glassEffect(.regular, in: Capsule())
                        .frame(maxWidth: 240)
                        
                        Spacer()
                        
                        // 日历视图切换
                        Button {
                            withAnimation(.spring(response: 0.4)) {
                                showingCalendar.toggle()
                            }
                        } label: {
                            Image(systemName: showingCalendar ? "list.bullet" : "calendar")
                                .font(.system(size: 14))
                        }
                        .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 8))
                        
                        // 新建
                        Button { isAddingTodo = true } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 8))
                        .keyboardShortcut("n", modifiers: .command)
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    
                    Divider().background(Color.white.opacity(0.07))
                    
                    if showingCalendar {
                        // 日历视图
                        TodoCalendarView(todos: todos)
                    } else {
                        // 任务列表
                        todoListArea
                    }
                }
                
                // 番茄钟悬浮条
                if pomodoro.isRunning || {
                    if case .paused = pomodoro.state { return true }
                    return false
                }() {
                    PomodoroFloatingBar(namespace: glassNamespace)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 20)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
        .sheet(isPresented: $isAddingTodo) {
            AddTodoSheet()
        }
    }
    
    // ── 左侧面板
    var sidebarPanel: some View {
        VStack(spacing: 0) {
            // 智能分组网格（仿提醒事项）
            LazyVGrid(columns: [.init(.flexible()), .init(.flexible())], spacing: 10) {
                ForEach(smartGroups, id: \.id) { group in
                    SmartGroupCard(
                        label: group.label,
                        icon: group.icon,
                        count: countFor(group.id),
                        color: group.color,
                        isSelected: selectedGroup == group.id
                    ) {
                        withAnimation(.spring(response: 0.3)) {
                            selectedGroup = group.id
                        }
                    }
                }
            }
            .padding(12)
            
            Divider().background(Color.white.opacity(0.07))
            
            // 科目分组
            VStack(alignment: .leading, spacing: 2) {
                Text("科目")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.tertiary)
                    .tracking(1.5)
                    .padding(.horizontal, 16)
                    .padding(.top, 14)
                    .padding(.bottom, 4)
                
                ForEach([
                    ("math",    "数学二",  "function",      Color.accentGold),
                    ("english", "英语二",  "textformat.abc", Color.accent),
                    ("cs408",   "408",    "cpu.fill",       Color.accentRed),
                    ("politics","政治",    "doc.text.fill",  Color.accentGreen),
                    ("general", "通用",    "tray.fill",      Color.init(white: 0.5)),
                ], id: \.0) { key, label, icon, color in
                    SubjectGroupRow(
                        key: key, label: label, icon: icon, color: color,
                        count: todos.filter { $0.subject == key && !$0.isDone }.count,
                        isSelected: selectedGroup == key
                    ) {
                        withAnimation(.spring(response: 0.3)) {
                            selectedGroup = key
                        }
                    }
                }
            }
            
            Spacer()
        }
        .background(.ultraThinMaterial)
    }
    
    // ── 任务列表区
    var todoListArea: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // 分组标题
                HStack {
                    Text(smartGroups.first(where: { $0.id == selectedGroup })?.label
                         ?? selectedGroup)
                        .font(.system(size: 28, weight: .bold))
                    
                    if !groupedTodos.isEmpty {
                        Text("\(groupedTodos.count)")
                            .font(.system(size: 13))
                            .foregroundStyle(.secondary)
                            .padding(.top, 6)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 28)
                .padding(.top, 24)
                .padding(.bottom, 16)
                
                // 任务列表
                LazyVStack(spacing: 1) {
                    ForEach(groupedTodos) { todo in
                        TodoRow(
                            todo: todo,
                            onToggle: { toggleTodo(todo) },
                            onPomodoro: { startPomodoro(todo) },
                            onDelete: { deleteTodo(todo) },
                            onSyncCalendar: { syncToCalendar(todo) }
                        )
                    }
                    
                    // 内联新建（仿提醒事项点击空白处新建）
                    if !isAddingTodo {
                        Button {
                            isAddingTodo = true
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "plus.circle.fill")
                                    .foregroundStyle(.accent)
                                    .font(.system(size: 18))
                                Text("新建提醒事项")
                                    .font(.system(size: 14))
                                    .foregroundStyle(.secondary)
                                Spacer()
                            }
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 80) // 为番茄钟浮动条留空间
            }
        }
    }
    
    // ── 操作函数
    
    func toggleTodo(_ todo: Todo) {
        withAnimation(.spring(response: 0.3)) {
            todo.isDone.toggle()
            todo.completedAt = todo.isDone ? Date() : nil
            if todo.isDone && pomodoro.isRunning {
                // 如果当前正在番茄这个任务，停止计时
                if case .running(let id, _, _) = pomodoro.state, id == todo.id {
                    pomodoro.stop()
                }
            }
        }
        try? context.save()
    }
    
    func deleteTodo(_ todo: Todo) {
        if let calID = todo.calendarEventID {
            calendarService.deleteEvent(identifier: calID)
        }
        context.delete(todo)
        try? context.save()
    }
    
    func startPomodoro(_ todo: Todo) {
        pomodoro.start(todo: todo, duration: 25)
    }
    
    func syncToCalendar(_ todo: Todo) {
        Task {
            if let id = await calendarService.syncTodo(todo) {
                todo.calendarEventID = id
                try? context.save()
            }
        }
    }
}
```

---

## 第六步：智能分组卡片（仿提醒事项）

```swift
// SmartGroupCard.swift
struct SmartGroupCard: View {
    let label: String
    let icon: String
    let count: Int
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    @State private var isHovered = false
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(color)
                        .shadow(color: color.opacity(0.6), radius: isHovered ? 8 : 3)
                    Spacer()
                    Text("\(count)")
                        .font(.system(size: 22, weight: .bold, design: .monospaced))
                        .foregroundStyle(.white)
                }
                Text(label)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.secondary)
            }
            .padding(14)
            .background(
                isSelected ? color.opacity(0.15) : Color.white.opacity(isHovered ? 0.07 : 0.04),
                in: RoundedRectangle(cornerRadius: 14, style: .continuous)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .strokeBorder(
                        isSelected ? color.opacity(0.35) : Color.white.opacity(0.08),
                        lineWidth: 0.7
                    )
            )
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .scaleEffect(isHovered ? 1.02 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.75), value: isHovered)
        .animation(.spring(response: 0.3), value: isSelected)
    }
}
```

---

## 第七步：任务行

```swift
// TodoRow.swift
struct TodoRow: View {
    @Bindable var todo: Todo
    let onToggle: () -> Void
    let onPomodoro: () -> Void
    let onDelete: () -> Void
    let onSyncCalendar: () -> Void
    
    @State private var isHovered = false
    @State private var showingDetail = false
    
    var body: some View {
        HStack(spacing: 14) {
            // 勾选圆圈（仿提醒事项）
            Button(action: onToggle) {
                ZStack {
                    Circle()
                        .strokeBorder(
                            todo.isDone ? Color.accentGreen : todo.priorityColor,
                            lineWidth: 1.5
                        )
                        .frame(width: 20, height: 20)
                    
                    if todo.isDone {
                        Image(systemName: "checkmark")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundStyle(.accentGreen)
                    }
                }
            }
            .buttonStyle(.plain)
            .animation(.spring(response: 0.3), value: todo.isDone)
            
            // 任务内容
            VStack(alignment: .leading, spacing: 3) {
                Text(todo.text)
                    .font(.system(size: 14))
                    .foregroundStyle(todo.isDone ? .secondary : .primary)
                    .strikethrough(todo.isDone, color: .secondary)
                    .lineLimit(2)
                
                // 元信息行
                HStack(spacing: 8) {
                    if let due = todo.dueDate {
                        HStack(spacing: 3) {
                            Image(systemName: "calendar")
                                .font(.system(size: 10))
                            Text(due.formatted(.relative(presentation: .named)))
                                .font(.system(size: 11))
                        }
                        .foregroundStyle(todo.isOverdue ? Color.accentRed : .secondary)
                    }
                    
                    if todo.pomodoroCount > 0 {
                        HStack(spacing: 3) {
                            Text("🍅")
                                .font(.system(size: 10))
                            Text("\(todo.pomodoroCount)")
                                .font(.system(size: 11))
                        }
                        .foregroundStyle(.secondary)
                    }
                    
                    if todo.calendarEventID != nil {
                        Image(systemName: "calendar.badge.checkmark")
                            .font(.system(size: 10))
                            .foregroundStyle(Color.accentGreen.opacity(0.7))
                    }
                }
            }
            
            Spacer()
            
            // hover 时的操作按钮
            if isHovered && !todo.isDone {
                HStack(spacing: 4) {
                    // 旗标
                    Button {
                        todo.isStarred.toggle()
                    } label: {
                        Image(systemName: todo.isStarred ? "flag.fill" : "flag")
                            .font(.system(size: 12))
                            .foregroundStyle(todo.isStarred ? Color.accentRed : .secondary)
                    }
                    .buttonStyle(.plain)
                    .help("旗标")
                    
                    // 番茄钟
                    Button(action: onPomodoro) {
                        Text("🍅")
                            .font(.system(size: 13))
                    }
                    .buttonStyle(.plain)
                    .help("开始专注")
                    
                    // 同步日历
                    Button(action: onSyncCalendar) {
                        Image(systemName: "calendar.badge.plus")
                            .font(.system(size: 12))
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                    .help("同步到日历")
                    .opacity(todo.dueDate != nil ? 1 : 0.3)
                    .disabled(todo.dueDate == nil)
                }
                .transition(.opacity.combined(with: .move(edge: .trailing)))
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 10)
        .background(isHovered ? Color.white.opacity(0.04) : .clear)
        .contentShape(Rectangle())
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
        .contextMenu {
            Button("标记完成") { onToggle() }
            Button(todo.isStarred ? "取消旗标" : "添加旗标") { todo.isStarred.toggle() }
            Divider()
            Button("开始专注 🍅") { onPomodoro() }
            if todo.dueDate != nil {
                Button("同步到系统日历") { onSyncCalendar() }
            }
            Divider()
            Button("删除", role: .destructive) { onDelete() }
        }
    }
}

extension Todo {
    var priorityColor: Color {
        switch priorityEnum {
        case .high:   return .accentRed
        case .medium: return .accentGold
        case .low:    return .accent
        case .none:   return Color(white: 0.4)
        }
    }
}
```

---

## 第八步：番茄钟悬浮条

```swift
// PomodoroFloatingBar.swift
struct PomodoroFloatingBar: View {
    @StateObject private var pomodoro = PomodoroService.shared
    var namespace: Namespace.ID
    
    var body: some View {
        HStack(spacing: 16) {
            // 番茄图标 + 计时
            HStack(spacing: 10) {
                Text("🍅")
                    .font(.system(size: 18))
                
                VStack(alignment: .leading, spacing: 1) {
                    Text(pomodoro.formattedTime)
                        .font(.system(size: 18, weight: .bold, design: .monospaced))
                        .foregroundStyle(.white)
                    Text(pomodoro.currentTodoText)
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .frame(maxWidth: 160, alignment: .leading)
                }
            }
            
            Spacer()
            
            // 进度条
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.white.opacity(0.1))
                        .frame(height: 3)
                    Capsule()
                        .fill(
                            LinearGradient(colors: [.accentRed, .accentGold],
                                           startPoint: .leading, endPoint: .trailing)
                        )
                        .frame(width: geo.size.width * pomodoro.progress, height: 3)
                        .animation(.linear(duration: 1), value: pomodoro.progress)
                }
            }
            .frame(height: 3)
            
            Spacer()
            
            // 暂停/继续/停止
            HStack(spacing: 8) {
                Button {
                    if pomodoro.isRunning {
                        pomodoro.pause()
                    }
                } label: {
                    Image(systemName: pomodoro.isRunning ? "pause.fill" : "play.fill")
                        .font(.system(size: 13))
                }
                .glassEffect(.regular.interactive(), in: Circle())
                .frame(width: 30, height: 30)
                
                Button(action: pomodoro.stop) {
                    Image(systemName: "xmark")
                        .font(.system(size: 11))
                }
                .glassEffect(.regular.interactive(), in: Circle())
                .frame(width: 30, height: 30)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(0.3), radius: 20, y: 4)
    }
}
```

---

## 第九步：日历视图

```swift
// TodoCalendarView.swift
import SwiftUI

struct TodoCalendarView: View {
    let todos: [Todo]
    
    @State private var displayedMonth = Date()
    
    var calendar: Calendar { .current }
    
    var monthDays: [Date?] {
        let comps = calendar.dateComponents([.year, .month], from: displayedMonth)
        let firstDay = calendar.date(from: comps)!
        let weekday = calendar.component(.weekday, from: firstDay) - 1
        let daysInMonth = calendar.range(of: .day, in: .month, for: displayedMonth)!.count
        
        var days: [Date?] = Array(repeating: nil, count: weekday)
        for d in 1...daysInMonth {
            var c = comps
            c.day = d
            days.append(calendar.date(from: c))
        }
        return days
    }
    
    func todosOn(_ date: Date) -> [Todo] {
        todos.filter { todo in
            guard let due = todo.dueDate else { return false }
            return calendar.isDate(due, inSameDayAs: date)
        }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 月份导航
                HStack {
                    Button {
                        displayedMonth = calendar.date(byAdding: .month, value: -1, to: displayedMonth)!
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                    .glassEffect(.regular.interactive(), in: Circle())
                    
                    Spacer()
                    
                    Text(displayedMonth.formatted(.dateTime.year().month(.wide)))
                        .font(.system(size: 18, weight: .semibold))
                    
                    Spacer()
                    
                    Button {
                        displayedMonth = calendar.date(byAdding: .month, value: 1, to: displayedMonth)!
                    } label: {
                        Image(systemName: "chevron.right")
                    }
                    .glassEffect(.regular.interactive(), in: Circle())
                }
                .padding(.horizontal, 28)
                .padding(.top, 20)
                
                // 周标题
                HStack {
                    ForEach(["日","一","二","三","四","五","六"], id: \.self) { day in
                        Text(day)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal, 28)
                
                // 日历格子
                LazyVGrid(columns: Array(repeating: .init(.flexible()), count: 7), spacing: 6) {
                    ForEach(monthDays.indices, id: \.self) { i in
                        if let date = monthDays[i] {
                            CalendarDayCell(
                                date: date,
                                todos: todosOn(date),
                                isToday: calendar.isDateInToday(date)
                            )
                        } else {
                            Color.clear
                                .frame(height: 52)
                        }
                    }
                }
                .padding(.horizontal, 20)
                
                Divider().padding(.horizontal, 28)
                
                // 本月有任务的日期列表
                let monthTodos = todos.filter { todo in
                    guard let due = todo.dueDate else { return false }
                    return calendar.isDate(due, equalTo: displayedMonth, toGranularity: .month)
                }.sorted { ($0.dueDate ?? Date()) < ($1.dueDate ?? Date()) }
                
                if monthTodos.isEmpty {
                    Text("本月没有带截止日期的任务")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                        .padding(.vertical, 20)
                } else {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("本月任务")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(.tertiary)
                            .tracking(1.5)
                            .padding(.horizontal, 28)
                        
                        ForEach(monthTodos) { todo in
                            HStack(spacing: 12) {
                                Circle()
                                    .fill(todo.isDone ? Color.accentGreen : todo.priorityColor)
                                    .frame(width: 7, height: 7)
                                Text(todo.text)
                                    .font(.system(size: 13))
                                    .strikethrough(todo.isDone)
                                    .foregroundStyle(todo.isDone ? .secondary : .primary)
                                Spacer()
                                if let due = todo.dueDate {
                                    Text(due.formatted(.dateTime.month().day()))
                                        .font(.system(size: 11, design: .monospaced))
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.horizontal, 28)
                            .padding(.vertical, 7)
                        }
                    }
                }
                
                Spacer(minLength: 40)
            }
        }
    }
}

struct CalendarDayCell: View {
    let date: Date
    let todos: [Todo]
    let isToday: Bool
    
    @State private var isHovered = false
    
    var doneTodos: [Todo] { todos.filter { $0.isDone } }
    var pendingTodos: [Todo] { todos.filter { !$0.isDone } }
    var overdueTodos: [Todo] { todos.filter { $0.isOverdue } }
    
    var body: some View {
        VStack(spacing: 3) {
            // 日期数字
            Text("\(Calendar.current.component(.day, from: date))")
                .font(.system(size: 14, weight: isToday ? .bold : .regular))
                .foregroundStyle(isToday ? .white : .primary)
                .frame(width: 28, height: 28)
                .background(
                    isToday ? Color.accent : (isHovered ? Color.white.opacity(0.08) : .clear),
                    in: Circle()
                )
            
            // 任务点指示器
            HStack(spacing: 2) {
                if !overdueTodos.isEmpty {
                    Circle().fill(Color.accentRed).frame(width: 4, height: 4)
                }
                if !pendingTodos.isEmpty {
                    Circle().fill(Color.accent).frame(width: 4, height: 4)
                }
                if !doneTodos.isEmpty {
                    Circle().fill(Color.accentGreen).frame(width: 4, height: 4)
                }
            }
            .frame(height: 6)
        }
        .frame(height: 52)
        .onHover { isHovered = $0 }
        .help(todos.isEmpty ? "" : "\(todos.count) 个任务")
    }
}
```

---

## 第十步：新建任务 Sheet

```swift
// AddTodoSheet.swift
struct AddTodoSheet: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    @State private var text = ""
    @State private var notes = ""
    @State private var subject = "general"
    @State private var priority = TodoPriority.none
    @State private var hasDueDate = false
    @State private var dueDate = Date()
    @State private var hasReminder = false
    @State private var reminderDate = Date()
    @State private var estimatedPomodoros = 1
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 标题
            Text("新建任务")
                .font(.system(size: 18, weight: .bold))
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 16)
            
            Divider()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // 任务名称
                    TextField("任务名称", text: $text)
                        .font(.system(size: 16))
                        .textFieldStyle(.plain)
                        .padding(14)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10))
                    
                    // 备注
                    TextField("备注（可选）", text: $notes, axis: .vertical)
                        .font(.system(size: 14))
                        .textFieldStyle(.plain)
                        .lineLimit(3)
                        .padding(14)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10))
                    
                    // 科目 + 优先级
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("科目").font(.system(size: 12)).foregroundStyle(.secondary)
                            Picker("", selection: $subject) {
                                Text("通用").tag("general")
                                Text("数学二").tag("math")
                                Text("英语二").tag("english")
                                Text("408").tag("cs408")
                                Text("政治").tag("politics")
                            }
                            .pickerStyle(.menu)
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text("优先级").font(.system(size: 12)).foregroundStyle(.secondary)
                            Picker("", selection: $priority) {
                                ForEach(TodoPriority.allCases, id: \.self) { p in
                                    Text(p.label).tag(p)
                                }
                            }
                            .pickerStyle(.menu)
                        }
                    }
                    
                    // 截止时间
                    VStack(alignment: .leading, spacing: 8) {
                        Toggle("截止时间", isOn: $hasDueDate)
                            .font(.system(size: 14))
                        if hasDueDate {
                            DatePicker("", selection: $dueDate)
                                .labelsHidden()
                                .padding(.leading, 4)
                        }
                    }
                    
                    // 提醒
                    VStack(alignment: .leading, spacing: 8) {
                        Toggle("提醒", isOn: $hasReminder)
                            .font(.system(size: 14))
                            .disabled(!hasDueDate)
                        if hasReminder && hasDueDate {
                            DatePicker("", selection: $reminderDate)
                                .labelsHidden()
                                .padding(.leading, 4)
                        }
                    }
                    
                    // 番茄预估
                    HStack {
                        Text("预计番茄数")
                            .font(.system(size: 14))
                        Spacer()
                        Stepper("\(estimatedPomodoros) 🍅", value: $estimatedPomodoros, in: 1...12)
                    }
                }
                .padding(24)
            }
            
            Divider()
            
            // 底部按钮
            HStack {
                Button("取消") { dismiss() }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("添加") { save() }
                    .buttonStyle(.borderedProminent)
                    .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .keyboardShortcut(.return, modifiers: .command)
            }
            .padding(24)
        }
        .frame(width: 440, height: 560)
    }
    
    func save() {
        let todo = Todo(text: text.trimmingCharacters(in: .whitespacesAndNewlines),
                        subject: subject)
        todo.notes = notes
        todo.priority = priority.rawValue
        todo.dueDate = hasDueDate ? dueDate : nil
        todo.reminderDate = (hasReminder && hasDueDate) ? reminderDate : nil
        todo.estimatedPomodoros = estimatedPomodoros
        context.insert(todo)
        try? context.save()
        dismiss()
    }
}
```

---

## 第十一步：更新侧边栏和路由

在 `AppPage` enum 中：

```swift
// 把原来的 .dailyLog 和 .notes 等整合，把 todo 单独拎出来
case todo = "todo"

// title / icon / accentColor
case .todo: return ("待办事项", "checkmark.circle.fill", Color.accentGreen)
```

`SidebarView` groups 里把"工具"改为：

```swift
("工具", [.todo, .notes, .wrongAnswer, .dailyLog, .assistant, .bookshelf]),
```

`ContentView` 路由加：

```swift
case .todo: TodoView()
```

---

## 第十二步：Info.plist 权限

在 Xcode → Target → Info → Custom macOS Application Target Properties，添加：

```
Key:   NSCalendarsFullAccessUsageDescription
Value: 考研知识库需要访问日历，以便将备考任务的截止日期同步到系统日历

Key:   NSUserNotificationsUsageDescription  
Value: 考研知识库需要发送通知，以便在番茄钟完成时提醒你
```

---

## 编译检查清单

- [ ] `EventKit` 已 import（CalendarService.swift）
- [ ] `UserNotifications` 已 import（PomodoroService.swift）
- [ ] `Charts` 已 import（DailyLogView.swift）
- [ ] Todo 模型更新后 SwiftData 迁移正常（如有旧数据，可删 App 重装）
- [ ] 待办事项页面：四个智能分组卡片正常显示
- [ ] 新建任务 Sheet 可以打开、保存
- [ ] 任务行 hover 时显示操作按钮
- [ ] 番茄钟可以开始，倒计时悬浮条显示在底部
- [ ] 日历视图切换正常，日历格子显示任务点
- [ ] 同步到系统日历：请求权限 → 创建「考研备考」日历 → 事件出现在系统日历 App 中

---

*依赖框架：EventKit · UserNotifications · Charts · SwiftData*
*适用版本：Xcode 26.3 · macOS Tahoe 26.2*
