//
//  TodoDetailView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct TodoDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var todo: Todo
    let calendarService: CalendarService
    let pomodoroTimer: PomodoroTimer
    let onDelete: () -> Void

    @State private var showingPomodoroOptions = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("标题", text: $todo.title)
                }

                Section {
                    Toggle("已完成", isOn: $todo.isCompleted)

                    Toggle("旗标", isOn: $todo.isFlagged)

                    Picker("优先级", selection: $todo.priorityRaw) {
                        ForEach(TodoPriority.allCases, id: \.rawValue) { priority in
                            Text(priority.label).tag(priority.rawValue)
                        }
                    }
                }

                Section("日期") {
                    DatePicker("截止日期", selection: Binding(
                        get: { todo.dueDate ?? Date() },
                        set: { todo.dueDate = $0 }
                    ), displayedComponents: [.date, .hourAndMinute])

                    Button(todo.dueDate == nil ? "设置日期" : "清除日期") {
                        if todo.dueDate == nil {
                            todo.dueDate = Date()
                        } else {
                            todo.dueDate = nil
                        }
                    }
                }

                Section("日历同步") {
                    if todo.calendarEventID != nil {
                        Label("已同步到日历", systemImage: "checkmark.circle.fill")
                            .foregroundColor(.green)

                        Button("取消同步") {
                            Task {
                                if let eventID = todo.calendarEventID {
                                    _ = await calendarService.removeTodoFromCalendar(eventID: eventID)
                                    todo.calendarEventID = nil
                                }
                            }
                        }
                    } else {
                        Button("同步到日历") {
                            Task {
                                let eventID = await calendarService.syncTodoToCalendar(todo: todo)
                                todo.calendarEventID = eventID
                            }
                        }
                    }
                }

                Section("番茄钟") {
                    HStack {
                        Text("已完成")
                        Spacer()
                        Text("\(todo.pomodoroCount) 个")
                            .foregroundColor(.secondary)
                    }

                    Stepper("目标: \(todo.pomodoroTarget) 个", value: $todo.pomodoroTarget, in: 0...20)

                    Button("开始专注") {
                        showingPomodoroOptions = true
                    }
                    .disabled(pomodoroTimer.isRunning)
                }

                Section("备注") {
                    TextEditor(text: $todo.notes)
                        .frame(minHeight: 100)
                }

                Section("列表") {
                    TextField("列表名称", text: $todo.list)
                }

                Section {
                    Button("删除待办", role: .destructive) {
                        onDelete()
                        dismiss()
                    }
                }
            }
            .navigationTitle("待办详情")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
            .confirmationDialog("选择专注时长", isPresented: $showingPomodoroOptions) {
                ForEach(PomodoroPreset.allCases, id: \.self) { preset in
                    Button(preset.label) {
                        pomodoroTimer.start(duration: preset, todo: todo)
                        dismiss()
                    }
                }
            }
        }
    }
}
