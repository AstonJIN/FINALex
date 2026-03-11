//
//  WrongAnswer.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftData

enum WrongAnswerReason: String, CaseIterable, Codable {
    case conceptUnclear = "概念不清"
    case careless = "粗心大意"
    case neverSeen = "没见过"
    case methodWrong = "方法错误"

    var icon: String {
        switch self {
        case .conceptUnclear: return "book.closed.fill"
        case .careless: return "exclamationmark.triangle.fill"
        case .neverSeen: return "questionmark.circle.fill"
        case .methodWrong: return "xmark.circle.fill"
        }
    }

    var color: String {
        switch self {
        case .conceptUnclear: return "blue"
        case .careless: return "orange"
        case .neverSeen: return "purple"
        case .methodWrong: return "red"
        }
    }
}

@Model
final class WrongAnswer {
    var id: UUID
    var subject: String
    var module: String
    var chapter: String
    var questionText: String
    var correctAnswer: String
    var myAnswer: String
    var reason: WrongAnswerReason
    var analysis: String
    var tags: [String]
    var reviewCount: Int
    var lastReviewDate: Date?
    var isResolved: Bool
    var createdAt: Date
    var updatedAt: Date

    // 图片支持
    @Attribute(.externalStorage) var questionImageData: Data?
    @Attribute(.externalStorage) var answerImageData: Data?
    @Attribute(.externalStorage) var analysisImageData: Data?

    init(
        subject: String,
        module: String = "",
        chapter: String = "",
        questionText: String,
        correctAnswer: String = "",
        myAnswer: String = "",
        reason: WrongAnswerReason = .conceptUnclear,
        analysis: String = "",
        tags: [String] = [],
        questionImageData: Data? = nil,
        answerImageData: Data? = nil,
        analysisImageData: Data? = nil
    ) {
        self.id = UUID()
        self.subject = subject
        self.module = module
        self.chapter = chapter
        self.questionText = questionText
        self.correctAnswer = correctAnswer
        self.myAnswer = myAnswer
        self.reason = reason
        self.analysis = analysis
        self.tags = tags
        self.reviewCount = 0
        self.lastReviewDate = nil
        self.isResolved = false
        self.createdAt = Date()
        self.updatedAt = Date()
        self.questionImageData = questionImageData
        self.answerImageData = answerImageData
        self.analysisImageData = analysisImageData
    }
}
