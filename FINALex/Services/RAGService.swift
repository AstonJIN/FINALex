//
//  RAGService.swift
//  FINALex
//
//  Created by Claude on 3/11/26.
//

import Foundation

struct RAGChunk: Codable, Sendable {
    let id: String
    let book: String
    let subject: String
    let title: String
    let text: String
    let charCount: Int?

    enum CodingKeys: String, CodingKey {
        case id, book, subject, title, text
        case charCount = "char_count"
    }
}

private struct RAGIndex: Codable, @unchecked Sendable {
    struct Meta: Codable, @unchecked Sendable {
        let totalChunks: Int
        let vocabSize: Int

        enum CodingKeys: String, CodingKey {
            case totalChunks = "total_chunks"
            case vocabSize = "vocab_size"
        }
    }
    let meta: Meta
    let chunks: [RAGChunk]
    let index: [String: [Int]]
}

actor RAGService {
    static let shared = RAGService()

    private var chunks: [RAGChunk] = []
    private var invertedIndex: [String: [Int]] = [:]
    private(set) var isLoaded = false
    private(set) var totalChunks = 0

    // 加载索引（只加载一次）
    func load() async {
        guard !isLoaded else { return }

        guard let url = Bundle.main.url(forResource: "rag_index", withExtension: "json") else {
            print("❌ RAG: rag_index.json 不在 Bundle 中")
            return
        }

        do {
            let data = try Data(contentsOf: url)
            // 在后台线程解码
            let decoded: RAGIndex = try await Task.detached { @Sendable in
                try JSONDecoder().decode(RAGIndex.self, from: data)
            }.value
            chunks = decoded.chunks
            invertedIndex = decoded.index
            totalChunks = chunks.count
            isLoaded = true
            print("✅ RAG 加载完成：\(chunks.count) 个段落，词汇量 \(invertedIndex.count)")
        } catch {
            print("❌ RAG 加载失败：\(error)")
        }
    }

    // BM25 检索
    func search(query: String, subject: String? = nil, topK: Int = 5) -> [RAGChunk] {
        guard isLoaded else { return [] }

        let queryTokens = tokenize(query)
        guard !queryTokens.isEmpty else { return [] }

        let N = Double(chunks.count)
        var scores = [Int: Double]()

        for token in queryTokens {
            guard let matchedIndices = invertedIndex[token] else { continue }
            let df = Double(matchedIndices.count)
            let idf = log((N - df + 0.5) / (df + 0.5) + 1.0)

            for idx in matchedIndices {
                guard idx < chunks.count else { continue }

                // 科目过滤
                if let sub = subject, sub != "全部", sub != "" {
                    guard chunks[idx].subject == sub else { continue }
                }

                let text = chunks[idx].text
                // 计算 token 在文本中出现次数
                let tf = Double(text.components(separatedBy: token).count - 1)
                guard tf > 0 else { continue }

                let dl = Double(text.count)
                let avgDl = 600.0
                let k1 = 1.5, b = 0.75
                let score = idf * tf * (k1 + 1) / (tf + k1 * (1 - b + b * dl / avgDl))
                scores[idx, default: 0] += score

                // 标题命中额外加权
                if chunks[idx].title.contains(token) {
                    scores[idx, default: 0] += idf * 0.5
                }
            }
        }

        // 取 Top-K
        return scores
            .sorted { $0.value > $1.value }
            .prefix(topK)
            .compactMap { idx, _ in
                idx < chunks.count ? chunks[idx] : nil
            }
    }

    // 构建 RAG 增强 prompt
    func buildRAGPrompt(question: String, subject: String? = nil) async -> String {
        if !isLoaded { await load() }

        let results = search(query: question, subject: subject, topK: 4)
        guard !results.isEmpty else { return question }

        let contextText = results.enumerated().map { i, chunk in
            "【\(i+1)】《\(chunk.book)》\(chunk.title.isEmpty ? "" : "— \(chunk.title)")\n\(chunk.text)"
        }.joined(separator: "\n\n---\n\n")

        return """
        以下是来自考研教材的相关原文，请基于这些内容回答问题。
        如原文中有直接答案请优先引用，若需要推理请说明。

        \(contextText)

        ---
        问题：\(question)
        """
    }

    // 分词（与 Python 脚本保持一致）
    private func tokenize(_ text: String) -> Set<String> {
        var tokens = Set<String>()

        // 英文和数字
        let pattern = try! NSRegularExpression(pattern: "[a-zA-Z0-9]{2,}")
        let ns = text as NSString
        pattern.enumerateMatches(in: text, range: NSRange(text.startIndex..., in: text)) { match, _, _ in
            if let range = match?.range {
                tokens.insert(ns.substring(with: range).lowercased())
            }
        }

        // 中文字符
        let cnChars = text.unicodeScalars
            .filter { $0.value >= 0x4E00 && $0.value <= 0x9FFF }
            .map { String($0) }

        // 2-gram
        for i in 0..<(cnChars.count - 1) {
            tokens.insert(cnChars[i] + cnChars[i+1])
        }
        // 3-gram
        for i in 0..<(cnChars.count - 2) {
            tokens.insert(cnChars[i] + cnChars[i+1] + cnChars[i+2])
        }

        return tokens
    }
}
