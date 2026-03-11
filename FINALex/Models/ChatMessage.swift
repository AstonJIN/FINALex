//
//  ChatMessage.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftData

@Model
final class ChatMessage {
    var id: UUID
    var content: String
    var role: String // "user", "assistant", "system"
    var createdAt: Date
    var attachments: [String]
    var attachmentData: [Data]
    var isStreaming: Bool
    var artifactContent: String?
    var artifactType: String? // "code", "markdown", "html"
    var session: ChatSession?

    init(
        id: UUID = UUID(),
        content: String,
        role: String,
        createdAt: Date = Date(),
        attachments: [String] = [],
        attachmentData: [Data] = [],
        isStreaming: Bool = false,
        artifactContent: String? = nil,
        artifactType: String? = nil,
        session: ChatSession? = nil
    ) {
        self.id = id
        self.content = content
        self.role = role
        self.createdAt = createdAt
        self.attachments = attachments
        self.attachmentData = attachmentData
        self.isStreaming = isStreaming
        self.artifactContent = artifactContent
        self.artifactType = artifactType
        self.session = session
    }
}
