//
//  KnowledgePoint.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftData

@Model
final class KnowledgePoint {
    var id: UUID
    var title: String
    var content: String
    var subject: String
    var chapter: String?
    var masteryLevel: Int // 0-未掌握, 1-部分掌握, 2-完全掌握
    var createdAt: Date
    var updatedAt: Date

    init(
        id: UUID = UUID(),
        title: String,
        content: String,
        subject: String,
        chapter: String? = nil,
        masteryLevel: Int = 0,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.subject = subject
        self.chapter = chapter
        self.masteryLevel = masteryLevel
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
