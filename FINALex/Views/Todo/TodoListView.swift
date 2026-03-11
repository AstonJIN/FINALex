//
//  TodoListView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

enum TodoFilter: String, CaseIterable {
    case today = "今天"
    case all = "全部"
    case flagged = "旗标"
    case completed = "已完成"

    var icon: String {
        switch self {
        case .today: return "calendar"
        case .all: return "tray.fill"
        case .flagged: return "flag.fill"
        case .completed: return "checkmark.circle.fill"
        }
    }
}

struct TodoListView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.colorScheme) var colorScheme
    @Query(sort: \Todo.createdAt, order: .reverse) private var allTodos: [Todo]
    @State private var selectedFilter: TodoFilter = .today
    @State private var searchText = ""
    @State private var showingCalendar = false
    @State private var calendarService = CalendarService()
    @State private var pomodoroTimer = PomodoroTimer()

    // 详情弹窗状态
    @State private var selectedTodo: Todo? = nil
    @State private var isCreatingNew = false
    @State private var showingDetailWindow = false

    var customLists: [String] {
        let lists = Set(allTodos.map { $0.list })
        return Array(lists).sorted()
    }

    var filteredTodos: [Todo] {
        var todos = allTodos

        if !searchText.isEmpty {
            todos = todos.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
        }

        switch selectedFilter {
        case .today:
            let calendar = Calendar.current
            todos = todos.filter { todo in
                guard let dueDate = todo.dueDate else { return false }
                return calendar.isDateInToday(dueDate) && !todo.isCompleted
            }
        case .all:
            todos = todos.filter { !$0.isCompleted }
        case .flagged:
            todos = todos.filter { $0.isFlagged && !$0.isCompleted }
        case .completed:
            todos = todos.filter { $0.isCompleted }
        }

        return todos
    }

    var body: some View {
        HStack(spacing: 0) {
            // 左侧过滤器栏
            VStack(alignment: .leading, spacing: 0) {
                Text("待办事项")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(colorScheme == .dark ? .white : .black)
                    .padding()

                List(selection: $selectedFilter) {
                    Section {
                        ForEach(TodoFilter.allCases, id: \.self) { filter in
                            HStack {
                                Image(systemName: filter.icon)
                                Text(filter.rawValue)
                            }
                            .foregroundColor(colorScheme == .dark ? .white : .black)
                            .tag(filter)
                        }
                    }

                    if !customLists.isEmpty {
                        Section("我的列表") {
                            ForEach(customLists, id: \.self) { list in
                                HStack {
                                    Image(systemName: "list.bullet")
                                    Text(list)
                                }
                                .foregroundColor(colorScheme == .dark ? .white : .black)
                            }
                        }
                    }
                }
                .listStyle(.sidebar)
                .scrollContentBackground(.hidden)
            }
            .frame(width: 220)
            .background(Color(nsColor: .controlBackgroundColor))

            Divider()

            // 右侧任务列表
            VStack(spacing: 0) {
                // 顶部工具栏
                HStack {
                    TextField("搜索", text: $searchText)
                        .textFieldStyle(.roundedBorder)
                        .frame(maxWidth: 300)

                    Spacer()

                    Button(action: { showingCalendar.toggle() }) {
                        Image(systemName: "calendar")
                            .font(.title3)
                    }
                    .buttonStyle(.plain)

                    Button(action: {
                        selectedTodo = nil
                        isCreatingNew = true
                        showingDetailWindow = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .buttonStyle(.plain)
                    .help("新建待办 ⌘N")
                    .keyboardShortcut("n", modifiers: .command)
                }
                .padding()

                if pomodoroTimer.isRunning {
                    PomodoroBarView(timer: pomodoroTimer)
                }

                // 任务列表
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 16, pinnedViews: [.sectionHeaders]) {
                        ForEach(groupedTodos.keys.sorted(), id: \.self) { date in
                            Section {
                                ForEach(groupedTodos[date] ?? []) { todo in
                                    TodoRowView(
                                        todo: todo,
                                        calendarService: calendarService,
                                        pomodoroTimer: pomodoroTimer,
                                        onDelete: { deleteTodo(todo) },
                                        onShowDetail: {
                                            selectedTodo = todo
                                            isCreatingNew = false
                                            showingDetailWindow = true
                                        }
                                    )
                                    .padding(.horizontal)
                                }
                            } header: {
                                Text(formatSectionDate(date))
                                    .font(.headline)
                                    .foregroundColor(colorScheme == .dark ? .white : .black)
                                    .padding(.horizontal)
                                    .padding(.vertical, 8)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color(nsColor: .controlBackgroundColor))
                            }
                        }
                    }
                    .padding(.vertical)
                }
            }
        }
        .sheet(isPresented: $showingDetailWindow) {
            TodoDetailPanel(
                todo: selectedTodo,
                isNew: isCreatingNew
            ) {
                showingDetailWindow = false
                selectedTodo = nil
            }
            .frame(minWidth: 420, maxWidth: 420, minHeight: 500, maxHeight: 800)
        }
        .sheet(isPresented: $showingCalendar) {
            CalendarView(calendarService: calendarService, todos: allTodos)
        }
    }

    var groupedTodos: [String: [Todo]] {
        Dictionary(grouping: filteredTodos) { todo in
            if let dueDate = todo.dueDate {
                return formatDate(dueDate)
            }
            return "无日期"
        }
    }

    func formatDate(_ date: Date) -> String {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) {
            return "今天"
        } else if calendar.isDateInTomorrow(date) {
            return "明天"
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "M月d日"
            return formatter.string(from: date)
        }
    }

    func formatSectionDate(_ dateString: String) -> String {
        dateString
    }

    func deleteTodo(_ todo: Todo) {
        if let eventID = todo.calendarEventID {
            Task {
                await calendarService.removeTodoFromCalendar(eventID: eventID)
            }
        }
        modelContext.delete(todo)
    }
}

struct TodoRowView: View {
    @Bindable var todo: Todo
    @Environment(\.colorScheme) var colorScheme
    let calendarService: CalendarService
    let pomodoroTimer: PomodoroTimer
    let onDelete: () -> Void
    let onShowDetail: () -> Void

    @State private var isHovered = false

    var body: some View {
        HStack(spacing: 12) {
            Button(action: { toggleComplete() }) {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundColor(todo.isCompleted ? .green : .gray)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 4) {
                Text(todo.title)
                    .strikethrough(todo.isCompleted)
                    .foregroundColor(todo.isCompleted ? .secondary : (colorScheme == .dark ? .white : .black))

                HStack(spacing: 8) {
                    if let dueDate = todo.dueDate {
                        Label(formatDueDate(dueDate), systemImage: "calendar")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    if todo.priority != .none {
                        Label(todo.priority.label, systemImage: "exclamationmark")
                            .font(.caption)
                            .foregroundColor(priorityColor(todo.priority))
                    }

                    if todo.pomodoroTarget > 0 {
                        Label("\(todo.pomodoroCount)/\(todo.pomodoroTarget)", systemImage: "timer")
                            .font(.caption)
                            .foregroundColor(.orange)
                    }
                }
            }

            Spacer()

            if todo.isFlagged {
                Image(systemName: "flag.fill")
                    .foregroundColor(.orange)
            }

            if todo.calendarEventID != nil {
                Image(systemName: "calendar.badge.checkmark")
                    .foregroundColor(.blue)
            }

            // ⓘ 按钮（hover 时显示）
            if isHovered {
                Button(action: onShowDetail) {
                    Image(systemName: "info.circle")
                        .font(.system(size: 16))
                        .foregroundColor(.secondary)
                }
                .buttonStyle(.plain)
                .help("查看详情")
                .transition(.opacity)
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 8)
        .background(isHovered ? Color.primary.opacity(0.04) : .clear, in: RoundedRectangle(cornerRadius: 6))
        .contentShape(Rectangle())
        .onTapGesture(count: 2) {
            onShowDetail()
        }
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
    }

    func toggleComplete() {
        todo.isCompleted.toggle()
        todo.completedAt = todo.isCompleted ? Date() : nil
    }

    func formatDueDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "M月d日"
        return formatter.string(from: date)
    }

    func priorityColor(_ priority: TodoPriority) -> Color {
        switch priority {
        case .none: return .secondary
        case .low: return .blue
        case .medium: return .orange
        case .high: return .red
        }
    }
}

struct PomodoroBarView: View {
    @Bindable var timer: PomodoroTimer

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text(timer.currentTodo?.title ?? "专注中")
                    .font(.headline)

                Spacer()

                Text(timer.formattedTime)
                    .font(.system(.title3, design: .monospaced))

                HStack(spacing: 12) {
                    if timer.isPaused {
                        Button(action: { timer.resume() }) {
                            Image(systemName: "play.fill")
                        }
                    } else {
                        Button(action: { timer.pause() }) {
                            Image(systemName: "pause.fill")
                        }
                    }

                    Button(action: { timer.stop() }) {
                        Image(systemName: "stop.fill")
                    }
                }
                .buttonStyle(.plain)
            }

            ProgressView(value: timer.progress)
                .tint(.orange)
        }
        .padding()
        .background(Color.orange.opacity(0.1))
    }
}

#Preview {
    TodoListView()
        .modelContainer(for: Todo.self, inMemory: true)
}
