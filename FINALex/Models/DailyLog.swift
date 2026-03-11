//
//  DailyLog.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftData

@Model
final class DailyLog {
    var id: UUID
    var date: Date
    var studyMinutes: Int
    var completedTasks: Int
    var mood: String // "great", "good", "normal", "bad"
    var note: String
    var subjects: [String] // 今日学习的科目
    var createdAt: Date

    init(
        date: Date = Date(),
        studyMinutes: Int = 0,
        completedTasks: Int = 0,
        mood: String = "normal",
        note: String = "",
        subjects: [String] = []
    ) {
        self.id = UUID()
        self.date = Calendar.current.startOfDay(for: date)
        self.studyMinutes = studyMinutes
        self.completedTasks = completedTasks
        self.mood = mood
        self.note = note
        self.subjects = subjects
        self.createdAt = Date()
    }
}
