# 构建考研知识库 RAG 索引
# 基于 /Users/jance/Documents/FINALex/BookList_MD 中的10本书
# Claude Code 执行指令

---

## 第一步：运行 Python 脚本构建索引

在项目根目录新建 `scripts/build_rag_index.py`，内容如下：

```python
#!/usr/bin/env python3
"""
考研知识库 RAG 索引构建脚本
输入：/Users/jance/Documents/FINALex/BookList_MD/（MinerU 导出的 MD 文件）
输出：/Users/jance/Documents/FINALex/KaoyanKB/Resources/rag_index.json
"""

import os, re, json
from pathlib import Path

# ── 书名到科目的精确映射（根据截图中的实际文件名）
BOOK_CONFIG = {
    # 关键词匹配 → (科目, 简称, 优先级)
    "高等数学 上册":          ("数学", "同济高数上册", 1),
    "高等数学 下册":          ("数学", "同济高数下册", 1),
    "线性代数（第六版）":      ("数学", "同济线代", 1),
    "线性代数附册":           ("数学", "线代辅导", 2),
    "王道计算机网络":         ("408",  "王道网络", 1),
    "王道操作系统":           ("408",  "王道操作系统", 1),
    "王道计算机组成原理":     ("408",  "王道组原", 1),
    "王道数据结构":           ("408",  "王道数据结构", 1),
    "考研数学·复习全书·基础篇·线性代数基础": ("数学", "李永乐线代", 1),
    "考研数学复习全书·基础篇·线性代数基础": ("数学", "李永乐线代学习", 2),
}

def detect_book(folder_name: str) -> tuple:
    """根据文件夹名称检测书目信息"""
    for key, (subject, short_name, priority) in BOOK_CONFIG.items():
        if key in folder_name:
            return subject, short_name, priority
    # 未匹配到，用文件夹名前20字符
    return "其他", folder_name[:20], 3

def clean_text(text: str) -> str:
    """清理 MinerU 输出的噪声"""
    # 去掉页眉页脚残留（通常是短行 + 数字）
    lines = text.split('\n')
    cleaned = []
    for line in lines:
        stripped = line.strip()
        # 跳过纯数字行（页码）
        if re.match(r'^\d+$', stripped):
            continue
        # 跳过过短的行（可能是页眉残留，但保留公式行）
        if len(stripped) < 3 and not stripped.startswith('$'):
            continue
        cleaned.append(line)
    return '\n'.join(cleaned)

def chunk_markdown(md_text: str, book_short: str, subject: str,
                   max_chars: int = 700) -> list:
    """
    智能切割策略：
    1. 优先按 ## 二级标题切割（章节边界）
    2. 超长 section 按段落再切
    3. 保留 LaTeX 公式完整性（不在 $$ 中间切断）
    """
    chunks = []
    chunk_id = 0
    
    # 按二级标题分割
    sections = re.split(r'\n(?=#{1,3} )', md_text)
    
    for section in sections:
        section = clean_text(section).strip()
        if len(section) < 40:
            continue
        
        # 提取标题
        title_match = re.match(r'#{1,3}\s+(.+)', section)
        title = title_match.group(1).strip() if title_match else ""
        
        def make_chunk(text: str) -> dict:
            nonlocal chunk_id
            c = {
                "id": f"{book_short}_{chunk_id:05d}",
                "book": book_short,
                "subject": subject,
                "title": title,
                "text": text.strip(),
                "char_count": len(text.strip())
            }
            chunk_id += 1
            return c
        
        if len(section) <= max_chars:
            chunks.append(make_chunk(section))
        else:
            # 按段落切，注意不要在 LaTeX 块中间切断
            paragraphs = re.split(r'\n\n+', section)
            current = ""
            in_latex_block = False
            
            for para in paragraphs:
                # 检测 $$ 块
                latex_count = para.count('$$')
                if latex_count % 2 == 1:
                    in_latex_block = not in_latex_block
                
                if in_latex_block:
                    current += "\n\n" + para
                    continue
                
                if len(current) + len(para) < max_chars:
                    current += "\n\n" + para
                else:
                    if len(current.strip()) > 40:
                        chunks.append(make_chunk(current))
                    current = para
            
            if len(current.strip()) > 40:
                chunks.append(make_chunk(current))
    
    return chunks

def build_inverted_index(chunks: list) -> dict:
    """构建倒排索引（用于 Swift 端 BM25 检索）"""
    index = {}
    
    for i, chunk in enumerate(chunks):
        text = chunk['text'] + ' ' + chunk['title']
        tokens = tokenize(text)
        for token in tokens:
            if token not in index:
                index[token] = []
            if i not in index[token]:
                index[token].append(i)
    
    return index

def tokenize(text: str) -> set:
    """分词：英文词 + 中文 2-gram + 中文 3-gram"""
    tokens = set()
    
    # 英文单词（含数字）
    en_words = re.findall(r'[a-zA-Z0-9]{2,}', text)
    tokens.update(w.lower() for w in en_words)
    
    # LaTeX 命令关键词（保留部分重要命令）
    latex_cmds = re.findall(r'\\(lim|int|sum|frac|sqrt|partial|infty|alpha|beta|gamma|lambda|sigma|theta|pi|nabla|det|rank|ker)', text)
    tokens.update(latex_cmds)
    
    # 中文字符提取
    cn_chars = re.findall(r'[\u4e00-\u9fff]', text)
    
    # 2-gram
    for i in range(len(cn_chars) - 1):
        tokens.add(cn_chars[i] + cn_chars[i+1])
    
    # 3-gram
    for i in range(len(cn_chars) - 2):
        tokens.add(cn_chars[i] + cn_chars[i+1] + cn_chars[i+2])
    
    return tokens

# ── 主流程
def main():
    md_root = Path("/Users/jance/Documents/FINALex/BookList_MD")
    output_dir = Path("/Users/jance/Documents/FINALex/KaoyanKB/Resources")
    output_dir.mkdir(parents=True, exist_ok=True)
    
    if not md_root.exists():
        print(f"❌ 找不到目录：{md_root}")
        return
    
    all_chunks = []
    stats = {}
    
    # 遍历所有子文件夹
    folders = sorted([f for f in md_root.iterdir() if f.is_dir()])
    
    for folder in folders:
        # 找 MD 文件
        md_files = list(folder.glob("*.md"))
        if not md_files:
            # 有些 MinerU 输出直接在子目录里
            md_files = list(folder.rglob("*.md"))
        
        if not md_files:
            print(f"⚠️  跳过（无 MD 文件）：{folder.name}")
            continue
        
        # 选最大的 MD 文件（主内容）
        md_file = max(md_files, key=lambda f: f.stat().st_size)
        
        subject, short_name, priority = detect_book(folder.name)
        
        print(f"📖 处理：{short_name} ({subject}) ← {md_file.name}")
        
        try:
            md_text = md_file.read_text(encoding='utf-8', errors='ignore')
        except Exception as e:
            print(f"   ❌ 读取失败：{e}")
            continue
        
        chunks = chunk_markdown(md_text, short_name, subject)
        all_chunks.extend(chunks)
        
        stats[short_name] = {
            "subject": subject,
            "chunks": len(chunks),
            "chars": sum(c['char_count'] for c in chunks)
        }
        
        print(f"   ✅ {len(chunks)} 个段落，"
              f"总字符 {stats[short_name]['chars']:,}")
    
    if not all_chunks:
        print("❌ 没有找到任何内容，请检查 MD 文件路径")
        return
    
    # 构建倒排索引
    print(f"\n⚙️  构建倒排索引（{len(all_chunks)} 个段落）...")
    inverted = build_inverted_index(all_chunks)
    print(f"   词汇量：{len(inverted):,} 个 token")
    
    # 输出完整索引（chunks + inverted index）
    full_index = {
        "meta": {
            "version": "1.0",
            "total_chunks": len(all_chunks),
            "vocab_size": len(inverted),
            "books": stats
        },
        "chunks": all_chunks,
        "index": inverted   # token → [chunk_id 列表]
    }
    
    output_path = output_dir / "rag_index.json"
    
    print(f"\n💾 保存索引...")
    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump(full_index, f, ensure_ascii=False, separators=(',', ':'))
    
    size_mb = output_path.stat().st_size / 1024 / 1024
    
    print(f"\n{'='*50}")
    print(f"✅ 索引构建完成！")
    print(f"   文件：{output_path}")
    print(f"   大小：{size_mb:.1f} MB")
    print(f"   段落：{len(all_chunks):,} 个")
    print(f"   词汇：{len(inverted):,} 个 token")
    print(f"\n各书统计：")
    for name, s in stats.items():
        print(f"   {s['subject']:4} | {name:20} | {s['chunks']:4} 段落")

if __name__ == '__main__':
    main()
```

---

## 第二步：在 Terminal 运行

```bash
cd /Users/jance/Documents/FINALex
python3 scripts/build_rag_index.py
```

预计运行时间：2-5 分钟（10本书，约 500-800MB 原始 MD）
输出文件：`KaoyanKB/Resources/rag_index.json`（预计 40-80 MB）

---

## 第三步：把索引加入 Xcode 项目

1. 在 Xcode 左侧 Navigator 中，右键 `KaoyanKB/Resources/` 文件夹
2. 选 "Add Files to KaoyanKB..."
3. 选择 `rag_index.json`
4. 勾选 **Add to targets: KaoyanKB**
5. 确认 File Inspector 中 Target Membership 已勾选

---

## 第四步：新建 `Services/RAGService.swift`

```swift
import Foundation

struct RAGChunk: Codable {
    let id: String
    let book: String
    let subject: String
    let title: String
    let text: String
}

private struct RAGIndex: Codable {
    struct Meta: Codable {
        let totalChunks: Int
        let vocabSize: Int
        enum CodingKeys: String, CodingKey {
            case totalChunks = "total_chunks"
            case vocabSize = "vocab_size"
        }
    }
    let meta: Meta
    let chunks: [RAGChunk]
    let index: [String: [Int]]  // token → chunk 下标列表
}

actor RAGService {
    static let shared = RAGService()
    
    private var chunks: [RAGChunk] = []
    private var invertedIndex: [String: [Int]] = [:]
    private(set) var isLoaded = false
    private(set) var totalChunks = 0
    
    // ── 加载索引（只加载一次）
    func load() async {
        guard !isLoaded else { return }
        
        guard let url = Bundle.main.url(forResource: "rag_index", withExtension: "json") else {
            print("❌ RAG: rag_index.json 不在 Bundle 中")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode(RAGIndex.self, from: data)
            chunks = decoded.chunks
            invertedIndex = decoded.index
            totalChunks = chunks.count
            isLoaded = true
            print("✅ RAG 加载完成：\(chunks.count) 个段落，词汇量 \(invertedIndex.count)")
        } catch {
            print("❌ RAG 加载失败：\(error)")
        }
    }
    
    // ── BM25 检索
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
    
    // ── 构建 RAG 增强 prompt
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
    
    // ── 分词（与 Python 脚本保持一致）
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
```

---

## 第五步：接入 AI 助手

### `ChatDetailView.swift` 修改 sendMessage：

```swift
func sendMessage() {
    let rawText = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !rawText.isEmpty && !isLoading else { return }
    
    // 显示用户原始消息（不含 RAG 增强内容）
    let userMsg = ChatMessage(role: "user", content: rawText)
    if session.messages.isEmpty && session.title.isEmpty {
        session.title = String(rawText.prefix(30))
    }
    session.messages.append(userMsg)
    context.insert(userMsg)
    inputText = ""
    isLoading = true
    
    Task {
        // 判断是否需要 RAG（有教材相关性的问题才检索）
        let needsRAG = RAGService.shared.isLoaded &&
            !rawText.contains("帮我计划") &&
            !rawText.contains("今天") &&
            rawText.count > 5
        
        let finalPrompt: String
        if needsRAG {
            finalPrompt = await RAGService.shared.buildRAGPrompt(
                question: rawText,
                subject: ragSubjectFilter  // 用户选择的科目过滤
            )
        } else {
            finalPrompt = rawText
        }
        
        // 构建消息数组
        var messages: [[String: String]] = [
            ["role": "system", "content": kaoyanSystemPrompt]
        ]
        let history = session.messages.dropLast().suffix(6)
        for msg in history {
            messages.append(["role": msg.role, "content": msg.content])
        }
        messages.append(["role": "user", "content": finalPrompt])
        
        await streamGLM(messages: messages)
    }
}
```

### 输入区加 RAG 科目选择器：

```swift
// 在底部 statusBar 里加：
@State private var ragSubjectFilter = "全部"

HStack(spacing: 8) {
    // RAG 状态指示
    if RAGService.shared.isLoaded {
        HStack(spacing: 4) {
            Image(systemName: "books.vertical.fill")
                .font(.system(size: 10))
                .foregroundStyle(.accent)
            Text("知识库已加载")
                .font(.system(size: 10))
                .foregroundStyle(.secondary)
        }
        
        // 科目过滤
        Picker("", selection: $ragSubjectFilter) {
            Text("全部教材").tag("全部")
            Text("📐 数学").tag("数学")
            Text("💻 408").tag("408")
            Text("📖 英语").tag("英语")
        }
        .pickerStyle(.menu)
        .fixedSize()
        .labelsHidden()
        .font(.system(size: 11))
    } else {
        HStack(spacing: 4) {
            ProgressView().scaleEffect(0.6)
            Text("知识库加载中...")
                .font(.system(size: 10))
                .foregroundStyle(.tertiary)
        }
    }
    
    Spacer()
    // ... 原有的字数统计和快捷键提示
}
```

---

## 第六步：App 启动时预加载

### `KaoyanKBApp.swift`：

```swift
@main
struct KaoyanKBApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    // 后台静默加载 RAG 索引，不阻塞 UI
                    Task(priority: .utility) {
                        await RAGService.shared.load()
                    }
                }
        }
    }
}
```

---

## 验证脚本（可选）

运行 Python 脚本后，用这个快速验证检索质量：

```python
# scripts/test_search.py
import json, re
from pathlib import Path

index_path = Path("/Users/jance/Documents/FINALex/KaoyanKB/Resources/rag_index.json")
data = json.loads(index_path.read_text(encoding='utf-8'))
chunks = data['chunks']
inv = data['index']

def tokenize(text):
    tokens = set()
    words = re.findall(r'[a-zA-Z0-9]{2,}', text.lower())
    tokens.update(words)
    chars = re.findall(r'[\u4e00-\u9fff]', text)
    for i in range(len(chars)-1): tokens.add(chars[i]+chars[i+1])
    for i in range(len(chars)-2): tokens.add(chars[i]+chars[i+1]+chars[i+2])
    return tokens

def search(query, top_k=3):
    tokens = tokenize(query)
    N = len(chunks)
    scores = {}
    for t in tokens:
        if t not in inv: continue
        df = len(inv[t])
        idf = ((N - df + 0.5) / (df + 0.5) + 1)
        import math; idf = math.log(idf)
        for idx in inv[t]:
            tf = chunks[idx]['text'].count(t)
            scores[idx] = scores.get(idx, 0) + idf * tf
    top = sorted(scores.items(), key=lambda x: -x[1])[:top_k]
    return [(chunks[i]['book'], chunks[i]['title'], chunks[i]['text'][:100]) for i,_ in top]

# 测试几个考研常见问题
tests = [
    "极限的七种未定式",
    "矩阵的秩",
    "死锁的四个必要条件",
    "TCP三次握手",
    "线性相关线性无关",
]

for q in tests:
    print(f"\n🔍 {q}")
    for book, title, preview in search(q):
        print(f"   📖 {book} — {title}")
        print(f"      {preview}...")
```

```bash
python3 scripts/test_search.py
```

---

## 预期输出统计

| 书目 | 科目 | 预计段落数 |
|------|------|-----------|
| 同济高数上册 | 数学 | 600-900 |
| 同济高数下册 | 数学 | 500-800 |
| 同济线代 | 数学 | 300-500 |
| 线代附册 | 数学 | 200-400 |
| 李永乐线代（两册）| 数学 | 400-700 |
| 王道数据结构 | 408 | 600-900 |
| 王道组原 | 408 | 600-900 |
| 王道操作系统 | 408 | 500-800 |
| 王道计算机网络 | 408 | 400-700 |
| **合计** | | **4100-7400** |

index.json 预计大小：**25-50 MB**（含倒排索引）
