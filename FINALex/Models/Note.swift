//
//  Note.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import SwiftData
#if os(macOS)
import AppKit
#elseif os(iOS)
import UIKit
#endif

@Model
final class Note {
    var id: UUID
    var title: String
    var subject: String // "math"、"english"、"cs408"、"politics"
    var chapter: String
    var rtfData: Data // NSAttributedString 序列化为 RTF
    var plainText: String // 纯文本摘要，用于搜索和列表预览
    var isStarred: Bool
    var tags: [String]
    var createdAt: Date
    var updatedAt: Date

    init(subject: String = "cs408", title: String = "新笔记") {
        self.id = UUID()
        self.subject = subject
        self.chapter = ""
        self.title = title
        self.rtfData = Data()
        self.plainText = ""
        self.isStarred = false
        self.tags = []
        self.createdAt = Date()
        self.updatedAt = Date()
    }

    // 从 NSAttributedString 更新存储
    func updateContent(_ attrString: NSAttributedString) {
        plainText = attrString.string
        // 序列化为 RTF（包含图片、颜色、字体等所有富文本信息）
        rtfData = (try? attrString.data(
            from: NSRange(location: 0, length: attrString.length),
            documentAttributes: [.documentType: NSAttributedString.DocumentType.rtfd]
        )) ?? Data()
    }

    // 反序列化为 NSAttributedString
    func attributedString() -> NSAttributedString {
        guard !rtfData.isEmpty,
              let attrStr = try? NSAttributedString(
                data: rtfData,
                options: [.documentType: NSAttributedString.DocumentType.rtfd],
                documentAttributes: nil
              ) else {
            return NSAttributedString()
        }
        return attrStr
    }

    var preview: String {
        let text = plainText.trimmingCharacters(in: .whitespacesAndNewlines)
        return text.isEmpty ? "空笔记" : String(text.prefix(100))
    }

    var subjectLabel: String {
        switch subject {
        case "math":     return "数学"
        case "english":  return "英语"
        case "cs408":    return "408"
        case "politics": return "政治"
        default:         return "其他"
        }
    }

    var subjectColor: String {
        switch subject {
        case "math":     return "gold"
        case "english":  return "blue"
        case "cs408":    return "red"
        case "politics": return "green"
        default:         return "secondary"
        }
    }
}
