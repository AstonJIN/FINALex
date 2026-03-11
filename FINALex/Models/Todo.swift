//
//  Todo.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftData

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
        case .medium: return "orange"
        case .high:   return "red"
        }
    }
}

@Model
final class Todo {
    var id: UUID
    var title: String
    var isCompleted: Bool
    var dueDate: Date?
    var priorityRaw: Int
    var list: String
    var tags: [String]
    var notes: String
    var isFlagged: Bool
    var calendarEventID: String?
    var pomodoroCount: Int
    var pomodoroTarget: Int
    var createdAt: Date
    var completedAt: Date?

    // 新增字段
    var attachments: [TodoAttachment] = []
    var repeatRule: String = "never"
    var urlString: String = ""

    var priority: TodoPriority {
        get { TodoPriority(rawValue: priorityRaw) ?? .none }
        set { priorityRaw = newValue.rawValue }
    }

    init(
        id: UUID = UUID(),
        title: String,
        isCompleted: Bool = false,
        dueDate: Date? = nil,
        priority: TodoPriority = .none,
        list: String = "我的列表",
        tags: [String] = [],
        notes: String = "",
        isFlagged: Bool = false,
        calendarEventID: String? = nil,
        pomodoroCount: Int = 0,
        pomodoroTarget: Int = 0,
        createdAt: Date = Date(),
        completedAt: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.dueDate = dueDate
        self.priorityRaw = priority.rawValue
        self.list = list
        self.tags = tags
        self.notes = notes
        self.isFlagged = isFlagged
        self.calendarEventID = calendarEventID
        self.pomodoroCount = pomodoroCount
        self.pomodoroTarget = pomodoroTarget
        self.createdAt = createdAt
        self.completedAt = completedAt
    }
}
