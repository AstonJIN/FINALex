//
//  ChatService.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation

class ChatService {
    func sendMessage(_ message: String, session: ChatSession, apiKey: String, apiEndpoint: String, modelName: String) async throws -> String {
        guard !apiKey.isEmpty else {
            throw ChatError.missingAPIKey
        }

        // 直接使用提供的端点 URL（OpenAI 兼容格式为主）
        guard let url = URL(string: apiEndpoint) else {
            throw ChatError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.timeoutInterval = 60

        // 构建消息历史（OpenAI 兼容格式）
        var allMessages = [[String: Any]]()

        // 添加系统消息
        allMessages.append([
            "role": "system",
            "content": """
你是一位专业的考研辅导助手，正在帮助一位安徽师范大学计算机科学与技术专业的大三学生备考华东师范大学085404计算机技术专硕。

初试科目：政治（101）、英语二（204）、数学二（302）、408计算机学科专业基础

目标：总分370分以上（政治70+，英语二75+，数学二120+，408 105+）

你可以：
1. 解答数学二的具体计算题，给出详细推导过程
2. 解析408中数据结构、组原、操作系统、计算机网络的知识点
3. 提供英语二的阅读分析、写作建议
4. 回答政治相关问题（马原、毛中特、史纲、思修）
5. 提供备考建议、时间管理方案
6. 分析华东师范大学的考情、复试要求

回答风格：专业、简洁、有针对性，对于计算类问题给出完整解题步骤。
"""
        ])

        // 添加历史消息
        let messages = session.messages
            .sorted(by: { $0.createdAt < $1.createdAt })
            .map { msg in
                ["role": msg.role, "content": msg.content]
            }
        allMessages.append(contentsOf: messages)

        // 构建请求体（OpenAI 兼容格式）
        let body: [String: Any] = [
            "model": modelName,
            "messages": allMessages,
            "temperature": 0.7,
            "stream": false
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw ChatError.invalidResponse
        }

        guard httpResponse.statusCode == 200 else {
            // 尝试解析错误信息
            if let errorJson = try? JSONSerialization.jsonObject(with: data) as? [String: Any] {
                if let errorMsg = errorJson["error"] as? [String: Any],
                   let message = errorMsg["message"] as? String {
                    throw ChatError.apiError(message: message)
                } else if let message = errorJson["message"] as? String {
                    throw ChatError.apiError(message: message)
                }
            }
            throw ChatError.httpError(statusCode: httpResponse.statusCode)
        }

        // 解析响应（OpenAI 兼容格式）
        let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]

        guard let choices = json?["choices"] as? [[String: Any]],
              let firstChoice = choices.first,
              let message = firstChoice["message"] as? [String: Any],
              let content = message["content"] as? String else {
            throw ChatError.invalidResponse
        }

        return content
    }
}

enum ChatError: LocalizedError {
    case missingAPIKey
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case apiError(message: String)

    var errorDescription: String? {
        switch self {
        case .missingAPIKey:
            return "请在设置中配置 API Key"
        case .invalidURL:
            return "无效的 API 端点 URL"
        case .invalidResponse:
            return "无效的响应格式"
        case .httpError(let statusCode):
            return "HTTP 错误：\(statusCode)"
        case .apiError(let message):
            return "API 错误：\(message)"
        }
    }
}
