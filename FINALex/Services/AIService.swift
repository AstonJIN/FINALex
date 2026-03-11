//
//  AIService.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class AIService: ObservableObject {
    @Published var isProcessing = false

    @AppStorage("apiKey") private var apiKey = ""
    @AppStorage("apiEndpoint") private var apiEndpoint = "https://api.anthropic.com"
    @AppStorage("modelName") private var modelName = "claude-3-5-sonnet-20241022"

    private let chatService = ChatService()

    func sendMessage(_ content: String, attachments: [Data] = [], session: ChatSession) async throws {
        isProcessing = true
        defer { isProcessing = false }

        let response = try await chatService.sendMessage(
            content,
            session: session,
            apiKey: apiKey,
            apiEndpoint: apiEndpoint,
            modelName: modelName
        )

        let assistantMessage = ChatMessage(
            content: response,
            role: "assistant"
        )

        session.messages.append(assistantMessage)
        session.updatedAt = Date()
    }

    func streamMessage(_ content: String, attachments: [Data] = [], session: ChatSession) async throws {
        isProcessing = true
        defer { isProcessing = false }

        let assistantMessage = ChatMessage(
            content: "",
            role: "assistant",
            isStreaming: true
        )

        session.messages.append(assistantMessage)

        let response = try await chatService.sendMessage(
            content,
            session: session,
            apiKey: apiKey,
            apiEndpoint: apiEndpoint,
            modelName: modelName
        )

        // 模拟流式输出效果
        for char in response {
            try await Task.sleep(nanoseconds: 30_000_000)
            assistantMessage.content.append(char)
        }

        assistantMessage.isStreaming = false
        session.updatedAt = Date()
    }
}
