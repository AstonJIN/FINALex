//
//  iOSTodoView.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct iOSTodoView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Todo.createdAt, order: .reverse) private var todos: [Todo]
    @State private var searchText = ""
    @State private var filterMode: TodoFilterMode = .all
    @State private var showingAddSheet = false

    var filteredTodos: [Todo] {
        var result = todos

        switch filterMode {
        case .all:
            break
        case .today:
            result = result.filter { todo in
                guard let dueDate = todo.dueDate else { return false }
                return Calendar.current.isDateInToday(dueDate)
            }
        case .flagged:
            result = result.filter { $0.isFlagged }
        case .completed:
            result = result.filter { $0.isCompleted }
        }

        if !searchText.isEmpty {
            result = result.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
        }

        return result
    }

    var body: some View {
        List {
            ForEach(filteredTodos) { todo in
                NavigationLink(destination: iOSTodoDetailView(todo: todo)) {
                    TodoRow(todo: todo)
                }
            }
            .onDelete(perform: deleteTodos)
        }
        .searchable(text: $searchText, prompt: "搜索待办")
        .navigationTitle("待办事项")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Menu {
                    Button(action: { filterMode = .all }) {
                        Label("全部", systemImage: filterMode == .all ? "checkmark" : "")
                    }
                    Button(action: { filterMode = .today }) {
                        Label("今天", systemImage: filterMode == .today ? "checkmark" : "")
                    }
                    Button(action: { filterMode = .flagged }) {
                        Label("旗标", systemImage: filterMode == .flagged ? "checkmark" : "")
                    }
                    Button(action: { filterMode = .completed }) {
                        Label("已完成", systemImage: filterMode == .completed ? "checkmark" : "")
                    }
                } label: {
                    Label(filterMode.displayName, systemImage: "line.3.horizontal.decrease.circle")
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            iOSAddTodoSheet()
        }
    }

    func deleteTodos(at offsets: IndexSet) {
        for index in offsets {
            context.delete(filteredTodos[index])
        }
    }
}

enum TodoFilterMode {
    case all, today, flagged, completed

    var displayName: String {
        switch self {
        case .all: return "全部"
        case .today: return "今天"
        case .flagged: return "旗标"
        case .completed: return "已完成"
        }
    }
}

struct TodoRow: View {
    @Bindable var todo: Todo

    var body: some View {
        HStack(spacing: 12) {
            Button {
                todo.isCompleted.toggle()
                if todo.isCompleted {
                    todo.completedAt = Date()
                } else {
                    todo.completedAt = nil
                }
            } label: {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundStyle(todo.isCompleted ? .green : .secondary)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(todo.title)
                        .font(.system(size: 15))
                        .strikethrough(todo.isCompleted)
                        .foregroundStyle(todo.isCompleted ? .secondary : .primary)

                    if todo.isFlagged {
                        Image(systemName: "flag.fill")
                            .font(.caption)
                            .foregroundStyle(.orange)
                    }
                }

                HStack(spacing: 8) {
                    if let dueDate = todo.dueDate {
                        Label(dueDate.formatted(.dateTime.month().day()), systemImage: "calendar")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    if todo.priority != .none {
                        Text(priorityText(todo.priority))
                            .font(.caption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(priorityColor(todo.priority).opacity(0.15), in: Capsule())
                            .foregroundStyle(priorityColor(todo.priority))
                    }

                    if todo.pomodoroCount > 0 {
                        Label("\(todo.pomodoroCount)", systemImage: "timer")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }

    func priorityText(_ priority: TodoPriority) -> String {
        switch priority {
        case .none: return ""
        case .low: return "低"
        case .medium: return "中"
        case .high: return "高"
        }
    }

    func priorityColor(_ priority: TodoPriority) -> Color {
        switch priority {
        case .none: return .gray
        case .low: return .blue
        case .medium: return .orange
        case .high: return .red
        }
    }
}

struct iOSAddTodoSheet: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var notes = ""
    @State private var dueDate: Date?
    @State private var priority: TodoPriority = .none
    @State private var isFlagged = false
    @State private var showDatePicker = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("标题", text: $title)
                }

                Section {
                    Toggle("设置截止日期", isOn: $showDatePicker)
                    if showDatePicker {
                        DatePicker("截止日期", selection: Binding(
                            get: { dueDate ?? Date() },
                            set: { dueDate = $0 }
                        ), displayedComponents: [.date])
                    }
                }

                Section("优先级") {
                    Picker("优先级", selection: $priority) {
                        Text("无").tag(TodoPriority.none)
                        Text("低").tag(TodoPriority.low)
                        Text("中").tag(TodoPriority.medium)
                        Text("高").tag(TodoPriority.high)
                    }
                    .pickerStyle(.segmented)
                }

                Section {
                    Toggle("旗标", isOn: $isFlagged)
                }

                Section("备注") {
                    TextEditor(text: $notes)
                        .frame(height: 100)
                }
            }
            .navigationTitle("新建待办")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("添加") {
                        let todo = Todo(
                            title: title,
                            isCompleted: false,
                            dueDate: showDatePicker ? dueDate : nil,
                            priority: priority,
                            list: "默认",
                            tags: [],
                            notes: notes,
                            isFlagged: isFlagged
                        )
                        context.insert(todo)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}

struct iOSTodoDetailView: View {
    @Bindable var todo: Todo
    @Environment(\.modelContext) private var context

    var body: some View {
        Form {
            Section {
                TextField("标题", text: $todo.title)
            }

            Section {
                Toggle("已完成", isOn: $todo.isCompleted)
                Toggle("旗标", isOn: $todo.isFlagged)
            }

            Section("截止日期") {
                DatePicker("日期", selection: Binding(
                    get: { todo.dueDate ?? Date() },
                    set: { todo.dueDate = $0 }
                ), displayedComponents: [.date])
            }

            Section("优先级") {
                Picker("优先级", selection: $todo.priority) {
                    Text("无").tag(TodoPriority.none)
                    Text("低").tag(TodoPriority.low)
                    Text("中").tag(TodoPriority.medium)
                    Text("高").tag(TodoPriority.high)
                }
                .pickerStyle(.segmented)
            }

            Section("番茄钟") {
                HStack {
                    Text("已完成")
                    Spacer()
                    Text("\(todo.pomodoroCount) 个")
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("目标")
                    Spacer()
                    Stepper("\(todo.pomodoroTarget) 个", value: $todo.pomodoroTarget, in: 0...20)
                }
            }

            Section("备注") {
                TextEditor(text: $todo.notes)
                    .frame(height: 150)
            }
        }
        .navigationTitle("待办详情")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("保存") {
                    try? context.save()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        iOSTodoView()
            .modelContainer(sharedModelContainer)
    }
}
