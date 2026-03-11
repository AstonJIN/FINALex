//
//  MarkdownTextView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI

// 内容部分类型
enum ContentPartType {
    case text
    case code(language: String)
    case latexBlock     // $$ ... $$ 块级公式
    case latexInline    // $ ... $ 行内公式
}

struct ContentPart: Identifiable {
    let id = UUID()
    let text: String
    let type: ContentPartType
}

struct MarkdownTextView: View {
    let content: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(parseContent(content)) { part in
                switch part.type {
                case .latexBlock:
                    MathJaxView(latex: part.text, isDisplay: true)
                        .frame(height: 60)
                        .frame(maxWidth: .infinity)

                case .latexInline:
                    MathJaxView(latex: part.text, isDisplay: false)
                        .frame(height: 24)

                case .code(let lang):
                    CodeBlockView(code: part.text, language: lang)

                case .text:
                    if let attributed = try? AttributedString(markdown: part.text) {
                        Text(attributed)
                            .font(.system(size: 14))
                            .textSelection(.enabled)
                    } else {
                        Text(part.text)
                            .font(.system(size: 14))
                            .textSelection(.enabled)
                    }
                }
            }
        }
    }

    // 解析内容：按顺序处理 $$...$$ 块级公式、```...``` 代码块、$...$ 行内公式
    func parseContent(_ text: String) -> [ContentPart] {
        var parts: [ContentPart] = []
        var currentIndex = text.startIndex

        // 定义所有模式
        let patterns: [(type: ContentPartType, pattern: String)] = [
            (.latexBlock, "\\$\\$([\\s\\S]+?)\\$\\$"),
            (.code(language: ""), "```(\\w*)\\n([\\s\\S]*?)```"),
            (.latexInline, "\\$([^\\$\\n]+?)\\$")
        ]

        // 查找所有匹配项
        var matches: [(range: Range<String.Index>, part: ContentPart)] = []

        for (baseType, pattern) in patterns {
            if let regex = try? NSRegularExpression(pattern: pattern, options: []) {
                let nsRange = NSRange(text.startIndex..., in: text)
                let results = regex.matches(in: text, options: [], range: nsRange)

                for result in results {
                    if let range = Range(result.range, in: text) {
                        let matchText: String
                        let partType: ContentPartType

                        switch baseType {
                        case .latexBlock:
                            if let contentRange = Range(result.range(at: 1), in: text) {
                                matchText = String(text[contentRange])
                                partType = .latexBlock
                            } else {
                                continue
                            }

                        case .code:
                            if let langRange = Range(result.range(at: 1), in: text),
                               let codeRange = Range(result.range(at: 2), in: text) {
                                let lang = String(text[langRange])
                                matchText = String(text[codeRange])
                                partType = .code(language: lang)
                            } else {
                                continue
                            }

                        case .latexInline:
                            if let contentRange = Range(result.range(at: 1), in: text) {
                                matchText = String(text[contentRange])
                                partType = .latexInline
                            } else {
                                continue
                            }

                        default:
                            continue
                        }

                        matches.append((range: range, part: ContentPart(text: matchText, type: partType)))
                    }
                }
            }
        }

        // 按位置排序
        matches.sort { $0.range.lowerBound < $1.range.lowerBound }

        // 构建结果
        for match in matches {
            // 添加之前的文本
            if currentIndex < match.range.lowerBound {
                let textContent = String(text[currentIndex..<match.range.lowerBound])
                if !textContent.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    parts.append(ContentPart(text: textContent, type: .text))
                }
            }

            // 添加匹配的部分
            parts.append(match.part)
            currentIndex = match.range.upperBound
        }

        // 添加剩余文本
        if currentIndex < text.endIndex {
            let textContent = String(text[currentIndex...])
            if !textContent.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                parts.append(ContentPart(text: textContent, type: .text))
            }
        }

        // 如果没有匹配项，返回整个文本
        if parts.isEmpty {
            parts.append(ContentPart(text: text, type: .text))
        }

        return parts
    }
}

// 代码块视图
struct CodeBlockView: View {
    let code: String
    let language: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 代码块头部
            HStack {
                Text(language.isEmpty ? "代码" : language)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.secondary)

                Spacer()

                Button(action: { copyToClipboard() }) {
                    Image(systemName: "doc.on.doc")
                        .font(.system(size: 11))
                }
                .buttonStyle(.borderless)
                .help("复制代码")
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.primary.opacity(0.05))

            // 代码内容
            ScrollView(.horizontal, showsIndicators: false) {
                Text(code)
                    .font(.system(size: 13, design: .monospaced))
                    .textSelection(.enabled)
                    .padding(12)
            }
            .background(Color(nsColor: .textBackgroundColor))
        }
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .strokeBorder(Color.primary.opacity(0.1), lineWidth: 1)
        )
    }

    private func copyToClipboard() {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(code, forType: .string)
    }
}
