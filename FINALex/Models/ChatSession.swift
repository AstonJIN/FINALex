//
//  ChatSession.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftData

@Model
final class ChatSession {
    var id: UUID
    var title: String
    var projectID: UUID?
    var createdAt: Date
    var updatedAt: Date
    var isPinned: Bool
    @Relationship(deleteRule: .cascade, inverse: \ChatMessage.session)
    var messages: [ChatMessage]

    var displayTitle: String {
        title.isEmpty ? "新对话" : title
    }

    init(
        id: UUID = UUID(),
        title: String = "",
        projectID: UUID? = nil,
        createdAt: Date = Date(),
        updatedAt: Date = Date(),
        isPinned: Bool = false,
        messages: [ChatMessage] = []
    ) {
        self.id = id
        self.title = title
        self.projectID = projectID
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.isPinned = isPinned
        self.messages = messages
    }
}
