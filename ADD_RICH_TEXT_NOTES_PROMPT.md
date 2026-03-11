# 笔记本：富文本编辑器
# 合并「笔记管理」和「笔记编辑器」两个页面为一个
# 使用 NSTextView 包装实现富文本，支持图片/链接/彩色文字
# Claude Code 执行指令

---

## 第一步：删除旧页面

删除以下文件（或清空内容）：
- `Views/Notes/NotesView.swift`（旧的笔记管理页）
- 侧边栏里「笔记管理」和「笔记编辑器」两个入口，合并为一个「笔记本」

---

## 第二步：更新 Note 模型

### 更新 `Models/Note.swift`

内容存储从 `String` 改为 `Data`（RTF 格式），兼容富文本：

```swift
import SwiftData
import Foundation
import AppKit

@Model
class Note {
    var id: UUID
    var subject: String        // "math/english/cs408/politics"
    var chapter: String
    var title: String
    var rtfData: Data          // NSAttributedString 序列化为 RTF
    var plainText: String      // 纯文本摘要，用于搜索和列表预览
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
```

---

## 第三步：NSTextView 富文本编辑器组件

### 新建 `Views/Notes/RichTextEditor.swift`

```swift
import SwiftUI
import AppKit

// NSTextView 的 SwiftUI 包装
struct RichTextEditor: NSViewRepresentable {
    @Binding var attributedText: NSAttributedString
    var onTextChange: (NSAttributedString) -> Void
    var font: NSFont = .systemFont(ofSize: 15)
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeNSView(context: Context) -> NSScrollView {
        let scrollView = NSTextView.scrollableTextView()
        guard let textView = scrollView.documentView as? NSTextView else {
            return scrollView
        }
        
        // 基础配置
        textView.delegate = context.coordinator
        textView.isEditable = true
        textView.isSelectable = true
        textView.isRichText = true
        textView.allowsUndo = true
        textView.usesFindBar = true
        textView.isAutomaticSpellingCorrectionEnabled = false
        textView.isAutomaticQuoteSubstitutionEnabled = false
        textView.isAutomaticDashSubstitutionEnabled = false
        
        // 支持图片拖拽
        textView.importsGraphics = true
        textView.isEditable = true
        
        // 字体和颜色（跟随系统深浅色）
        textView.font = font
        textView.textColor = .labelColor
        textView.backgroundColor = .clear
        textView.drawsBackground = false
        
        // 内边距
        textView.textContainerInset = NSSize(width: 8, height: 12)
        
        // 允许图片粘贴
        textView.registerForDraggedTypes([
            .fileURL, .tiff, .png, .fileContents
        ])
        
        // 初始内容
        if !attributedText.string.isEmpty {
            textView.textStorage?.setAttributedString(attributedText)
        }
        
        scrollView.hasVerticalScroller = true
        scrollView.autohidesScrollers = true
        scrollView.drawsBackground = false
        scrollView.backgroundColor = .clear
        
        context.coordinator.textView = textView
        return scrollView
    }
    
    func updateNSView(_ scrollView: NSScrollView, context: Context) {
        guard let textView = scrollView.documentView as? NSTextView else { return }
        
        // 只在内容真正不同时才更新，避免光标跳动
        if textView.attributedString() != attributedText {
            let selectedRange = textView.selectedRange()
            textView.textStorage?.setAttributedString(attributedText)
            // 恢复光标位置
            let safeRange = NSRange(
                location: min(selectedRange.location, textView.string.count),
                length: 0
            )
            textView.setSelectedRange(safeRange)
        }
    }
    
    class Coordinator: NSObject, NSTextViewDelegate {
        var parent: RichTextEditor
        weak var textView: NSTextView?
        private var saveTask: Task<Void, Never>?
        
        init(_ parent: RichTextEditor) {
            self.parent = parent
        }
        
        func textDidChange(_ notification: Notification) {
            guard let tv = notification.object as? NSTextView else { return }
            let attrStr = tv.attributedString()
            parent.attributedText = attrStr
            
            // 防抖保存
            saveTask?.cancel()
            saveTask = Task {
                try? await Task.sleep(nanoseconds: 600_000_000)
                await MainActor.run {
                    parent.onTextChange(attrStr)
                }
            }
        }
    }
}
```

---

## 第四步：格式工具栏组件

### 新建 `Views/Notes/FormatToolbar.swift`

```swift
import SwiftUI
import AppKit

struct FormatToolbar: View {
    weak var textView: NSTextView?
    
    // 当前选中文字的格式状态
    @State private var isBold = false
    @State private var isItalic = false
    @State private var isUnderline = false
    @State private var currentColor: Color = .primary
    @State private var showingColorPicker = false
    @State private var showingLinkSheet = false
    @State private var linkURL = ""
    @State private var fontSize: CGFloat = 15
    
    // 预设颜色
    let quickColors: [(Color, NSColor)] = [
        (.primary,                    .labelColor),
        (.red,                        .systemRed),
        (.orange,                     .systemOrange),
        (.yellow,                     .systemYellow),
        (.green,                      .systemGreen),
        (Color(red:0.04,green:0.52,blue:1.0), .systemBlue),
        (.purple,                     .systemPurple),
        (Color(white: 0.5),           .secondaryLabelColor),
    ]
    
    var body: some View {
        HStack(spacing: 2) {
            // ── 标题级别
            Menu {
                Button("标题 1") { applyHeading(size: 24, weight: .bold) }
                Button("标题 2") { applyHeading(size: 20, weight: .semibold) }
                Button("标题 3") { applyHeading(size: 17, weight: .semibold) }
                Button("正文")   { applyHeading(size: 15, weight: .regular) }
                Button("代码块") { applyCodeBlock() }
            } label: {
                Image(systemName: "textformat.size")
                    .toolbarButtonStyle()
            }
            .menuStyle(.borderlessButton)
            .frame(width: 32)
            
            ToolbarDivider()
            
            // ── 粗体
            Button {
                toggleBold()
            } label: {
                Image(systemName: "bold")
                    .toolbarButtonStyle(active: isBold)
            }
            .keyboardShortcut("b", modifiers: .command)
            .help("粗体 ⌘B")
            
            // ── 斜体
            Button {
                toggleItalic()
            } label: {
                Image(systemName: "italic")
                    .toolbarButtonStyle(active: isItalic)
            }
            .keyboardShortcut("i", modifiers: .command)
            .help("斜体 ⌘I")
            
            // ── 下划线
            Button {
                toggleUnderline()
            } label: {
                Image(systemName: "underline")
                    .toolbarButtonStyle(active: isUnderline)
            }
            .keyboardShortcut("u", modifiers: .command)
            .help("下划线 ⌘U")
            
            // ── 删除线
            Button { toggleStrikethrough() } label: {
                Image(systemName: "strikethrough")
                    .toolbarButtonStyle()
            }
            .help("删除线")
            
            ToolbarDivider()
            
            // ── 列表
            Button { insertBulletList() } label: {
                Image(systemName: "list.bullet")
                    .toolbarButtonStyle()
            }
            .help("无序列表")
            
            Button { insertNumberedList() } label: {
                Image(systemName: "list.number")
                    .toolbarButtonStyle()
            }
            .help("有序列表")
            
            ToolbarDivider()
            
            // ── 颜色选择器
            HStack(spacing: 3) {
                ForEach(quickColors.indices, id: \.self) { i in
                    let (swiftColor, _) = quickColors[i]
                    Button {
                        applyColor(quickColors[i].1)
                    } label: {
                        Circle()
                            .fill(swiftColor)
                            .frame(width: 14, height: 14)
                            .overlay(Circle().strokeBorder(Color.primary.opacity(0.15), lineWidth: 0.5))
                    }
                    .buttonStyle(.plain)
                    .help("设置文字颜色")
                }
            }
            .padding(.horizontal, 4)
            
            ToolbarDivider()
            
            // ── 链接
            Button {
                showingLinkSheet = true
            } label: {
                Image(systemName: "link")
                    .toolbarButtonStyle()
            }
            .help("添加链接 ⌘K")
            .keyboardShortcut("k", modifiers: .command)
            
            // ── 插入图片
            Button { insertImage() } label: {
                Image(systemName: "photo.badge.plus")
                    .toolbarButtonStyle()
            }
            .help("插入图片")
            
            // ── 代码块高亮（行内代码）
            Button { toggleInlineCode() } label: {
                Image(systemName: "chevron.left.forwardslash.chevron.right")
                    .toolbarButtonStyle()
            }
            .help("行内代码")
            
            Spacer()
            
            // ── 对齐
            HStack(spacing: 2) {
                Button { setAlignment(.left) } label: {
                    Image(systemName: "text.alignleft").toolbarButtonStyle()
                }
                Button { setAlignment(.center) } label: {
                    Image(systemName: "text.aligncenter").toolbarButtonStyle()
                }
                Button { setAlignment(.right) } label: {
                    Image(systemName: "text.alignright").toolbarButtonStyle()
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
        .background(.bar)
        // 链接添加 sheet
        .sheet(isPresented: $showingLinkSheet) {
            LinkInputSheet(isPresented: $showingLinkSheet) { url, text in
                insertLink(url: url, displayText: text)
            }
        }
    }
    
    // ── 格式操作函数
    
    func toggleBold() {
        guard let tv = textView, tv.selectedRange().length > 0 else { return }
        let range = tv.selectedRange()
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        var existingFont = attrStr.attribute(.font, at: range.location, effectiveRange: nil) as? NSFont
            ?? NSFont.systemFont(ofSize: 15)
        
        let isCurrBold = existingFont.fontDescriptor.symbolicTraits.contains(.bold)
        if isCurrBold {
            existingFont = NSFontManager.shared.convert(existingFont, toNotHaveTrait: .boldFontMask)
        } else {
            existingFont = NSFontManager.shared.convert(existingFont, toHaveTrait: .boldFontMask)
        }
        attrStr.addAttribute(.font, value: existingFont, range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
        isBold = !isCurrBold
    }
    
    func toggleItalic() {
        guard let tv = textView, tv.selectedRange().length > 0 else { return }
        let range = tv.selectedRange()
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        var existingFont = attrStr.attribute(.font, at: range.location, effectiveRange: nil) as? NSFont
            ?? NSFont.systemFont(ofSize: 15)
        
        let isCurrItalic = existingFont.fontDescriptor.symbolicTraits.contains(.italic)
        if isCurrItalic {
            existingFont = NSFontManager.shared.convert(existingFont, toNotHaveTrait: .italicFontMask)
        } else {
            existingFont = NSFontManager.shared.convert(existingFont, toHaveTrait: .italicFontMask)
        }
        attrStr.addAttribute(.font, value: existingFont, range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
        isItalic = !isCurrItalic
    }
    
    func toggleUnderline() {
        guard let tv = textView, tv.selectedRange().length > 0 else { return }
        let range = tv.selectedRange()
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        let existing = attrStr.attribute(.underlineStyle, at: range.location, effectiveRange: nil) as? Int ?? 0
        let newVal = existing == 0 ? NSUnderlineStyle.single.rawValue : 0
        attrStr.addAttribute(.underlineStyle, value: newVal, range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
        isUnderline = newVal != 0
    }
    
    func toggleStrikethrough() {
        guard let tv = textView, tv.selectedRange().length > 0 else { return }
        let range = tv.selectedRange()
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        let existing = attrStr.attribute(.strikethroughStyle, at: range.location, effectiveRange: nil) as? Int ?? 0
        attrStr.addAttribute(.strikethroughStyle, value: existing == 0 ? NSUnderlineStyle.single.rawValue : 0, range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
    }
    
    func applyColor(_ color: NSColor) {
        guard let tv = textView, tv.selectedRange().length > 0 else { return }
        let range = tv.selectedRange()
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        attrStr.addAttribute(.foregroundColor, value: color, range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
    }
    
    func applyHeading(size: CGFloat, weight: NSFont.Weight) {
        guard let tv = textView else { return }
        let range = tv.selectedRange().length > 0
            ? tv.selectedRange()
            : paragraphRange(for: tv)
        
        let font = NSFont.systemFont(ofSize: size, weight: weight)
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        attrStr.addAttribute(.font, value: font, range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
    }
    
    func applyCodeBlock() {
        guard let tv = textView else { return }
        let range = tv.selectedRange().length > 0
            ? tv.selectedRange()
            : paragraphRange(for: tv)
        
        let codeFont = NSFont.monospacedSystemFont(ofSize: 13, weight: .regular)
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        attrStr.addAttribute(.font, value: codeFont, range: range)
        attrStr.addAttribute(.foregroundColor, value: NSColor.systemGreen, range: range)
        attrStr.addAttribute(.backgroundColor, value: NSColor.black.withAlphaComponent(0.08), range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
    }
    
    func toggleInlineCode() {
        guard let tv = textView, tv.selectedRange().length > 0 else { return }
        let range = tv.selectedRange()
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        let codeFont = NSFont.monospacedSystemFont(ofSize: 13, weight: .regular)
        attrStr.addAttribute(.font, value: codeFont, range: range)
        attrStr.addAttribute(.backgroundColor, value: NSColor.black.withAlphaComponent(0.08), range: range)
        tv.textStorage?.setAttributedString(attrStr)
        tv.setSelectedRange(range)
    }
    
    func insertBulletList() {
        guard let tv = textView else { return }
        tv.insertText("• ", replacementRange: tv.selectedRange())
    }
    
    func insertNumberedList() {
        guard let tv = textView else { return }
        // 计算当前行号
        let text = tv.string
        let cursorPos = tv.selectedRange().location
        let preceding = String(text.prefix(cursorPos))
        let lineNum = preceding.components(separatedBy: "\n").count
        tv.insertText("\(lineNum). ", replacementRange: tv.selectedRange())
    }
    
    func insertLink(url: String, displayText: String) {
        guard let tv = textView else { return }
        let linkStr = NSMutableAttributedString(string: displayText.isEmpty ? url : displayText)
        linkStr.addAttributes([
            .link: URL(string: url) as Any,
            .foregroundColor: NSColor.linkColor,
            .underlineStyle: NSUnderlineStyle.single.rawValue,
            .font: NSFont.systemFont(ofSize: 15)
        ], range: NSRange(location: 0, length: linkStr.length))
        
        tv.textStorage?.replaceCharacters(in: tv.selectedRange(), with: linkStr)
    }
    
    func insertImage() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.image]
        panel.allowsMultipleSelection = false
        panel.begin { response in
            guard response == .OK, let url = panel.url else { return }
            guard let image = NSImage(contentsOf: url) else { return }
            
            // 限制最大宽度
            let maxWidth: CGFloat = 600
            let size = image.size
            let scale = size.width > maxWidth ? maxWidth / size.width : 1.0
            let scaledSize = NSSize(width: size.width * scale, height: size.height * scale)
            
            let attachment = NSTextAttachment()
            attachment.image = image
            attachment.bounds = CGRect(origin: .zero, size: scaledSize)
            
            let attrStr = NSAttributedString(attachment: attachment)
            self.textView?.textStorage?.replaceCharacters(
                in: self.textView?.selectedRange() ?? NSRange(),
                with: attrStr
            )
        }
    }
    
    func setAlignment(_ alignment: NSTextAlignment) {
        guard let tv = textView else { return }
        let range = paragraphRange(for: tv)
        let attrStr = NSMutableAttributedString(attributedString: tv.attributedString())
        let style = NSMutableParagraphStyle()
        style.alignment = alignment
        attrStr.addAttribute(.paragraphStyle, value: style, range: range)
        tv.textStorage?.setAttributedString(attrStr)
    }
    
    func paragraphRange(for tv: NSTextView) -> NSRange {
        let text = tv.string as NSString
        let cursorPos = tv.selectedRange().location
        return text.paragraphRange(for: NSRange(location: cursorPos, length: 0))
    }
}

// ── 工具栏按钮样式扩展
extension Image {
    func toolbarButtonStyle(active: Bool = false) -> some View {
        self
            .font(.system(size: 13, weight: .medium))
            .frame(width: 28, height: 26)
            .background(active ? Color.accent.opacity(0.15) : Color.clear,
                        in: RoundedRectangle(cornerRadius: 5))
            .foregroundStyle(active ? Color.accent : Color.secondary)
    }
}

struct ToolbarDivider: View {
    var body: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.12))
            .frame(width: 1, height: 18)
            .padding(.horizontal, 4)
    }
}

// 链接输入 Sheet
struct LinkInputSheet: View {
    @Binding var isPresented: Bool
    var onConfirm: (String, String) -> Void
    
    @State private var url = ""
    @State private var displayText = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("添加链接")
                .font(.system(size: 16, weight: .semibold))
            
            VStack(alignment: .leading, spacing: 6) {
                Text("URL").font(.system(size: 12)).foregroundStyle(.secondary)
                TextField("https://", text: $url)
                    .textFieldStyle(.roundedBorder)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text("显示文字（可选）").font(.system(size: 12)).foregroundStyle(.secondary)
                TextField("留空则显示 URL", text: $displayText)
                    .textFieldStyle(.roundedBorder)
            }
            
            HStack {
                Button("取消") { isPresented = false }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("确认") {
                    guard !url.isEmpty else { return }
                    let fullURL = url.hasPrefix("http") ? url : "https://\(url)"
                    onConfirm(fullURL, displayText)
                    isPresented = false
                }
                .buttonStyle(.borderedProminent)
                .disabled(url.isEmpty)
                .keyboardShortcut(.return, modifiers: .command)
            }
        }
        .padding(24)
        .frame(width: 360)
    }
}
```

---

## 第五步：主笔记视图（合并版）

### 新建 `Views/Notes/NotesView.swift`（完全替换旧文件）

```swift
import SwiftUI
import SwiftData
import AppKit

struct NotesView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Note.updatedAt, order: .reverse) private var notes: [Note]
    
    @State private var selectedNote: Note?
    @State private var searchText = ""
    @State private var selectedSubject = "all"
    @State private var showingStarred = false
    @State private var attributedText = NSAttributedString()
    @State private var saveTask: Task<Void, Never>?
    
    // 用于工具栏访问 NSTextView
    @State private var textViewRef: NSTextView? = nil
    
    let subjects = [
        ("all",      "全部",  Color.primary),
        ("math",     "数学",  Color.accentGold),
        ("english",  "英语",  Color.accent),
        ("cs408",    "408",   Color.accentRed),
        ("politics", "政治",  Color.accentGreen),
    ]
    
    var filteredNotes: [Note] {
        notes.filter { note in
            let subjectMatch = selectedSubject == "all" || note.subject == selectedSubject
            let starMatch = !showingStarred || note.isStarred
            let searchMatch = searchText.isEmpty
                || note.title.localizedCaseInsensitiveContains(searchText)
                || note.plainText.localizedCaseInsensitiveContains(searchText)
            return subjectMatch && starMatch && searchMatch
        }
    }
    
    var body: some View {
        NavigationSplitView {
            // ── 左侧：笔记列表
            noteList
                .navigationSplitViewColumnWidth(min: 220, ideal: 250, max: 300)
        } detail: {
            // ── 右侧：编辑器
            if let note = selectedNote {
                editorArea(note: note)
            } else {
                emptyEditor
            }
        }
        .onChange(of: selectedNote) { _, newNote in
            if let note = newNote {
                attributedText = note.attributedString()
            }
        }
    }
    
    // ── 左侧笔记列表
    var noteList: some View {
        VStack(spacing: 0) {
            // 搜索框
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                    .font(.system(size: 12))
                TextField("搜索笔记…", text: $searchText)
                    .textFieldStyle(.plain)
                    .font(.system(size: 13))
                if !searchText.isEmpty {
                    Button { searchText = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                            .font(.system(size: 12))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.primary.opacity(0.06),
                        in: RoundedRectangle(cornerRadius: 8))
            .padding(.horizontal, 12)
            .padding(.top, 12)
            
            // 科目过滤
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(subjects, id: \.0) { key, label, color in
                        Button(label) { selectedSubject = key }
                            .font(.system(size: 11, weight: .medium))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(
                                selectedSubject == key
                                    ? color.opacity(0.15) : Color.primary.opacity(0.05),
                                in: Capsule()
                            )
                            .overlay(
                                Capsule().strokeBorder(
                                    selectedSubject == key
                                        ? color.opacity(0.35) : Color.clear,
                                    lineWidth: 0.6
                                )
                            )
                            .foregroundStyle(selectedSubject == key ? color : .secondary)
                            .buttonStyle(.plain)
                    }
                    
                    // 星标过滤
                    Button {
                        showingStarred.toggle()
                    } label: {
                        Image(systemName: showingStarred ? "star.fill" : "star")
                            .font(.system(size: 11))
                    }
                    .padding(6)
                    .background(
                        showingStarred ? Color.accentGold.opacity(0.15) : Color.primary.opacity(0.05),
                        in: Circle()
                    )
                    .foregroundStyle(showingStarred ? Color.accentGold : .secondary)
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }
            
            Divider()
            
            // 笔记列表
            if filteredNotes.isEmpty {
                VStack(spacing: 10) {
                    Spacer()
                    Image(systemName: searchText.isEmpty ? "note.text" : "magnifyingglass")
                        .font(.system(size: 32, weight: .ultraLight))
                        .foregroundStyle(.quaternary)
                    Text(searchText.isEmpty ? "暂无笔记" : "没有找到「\(searchText)」")
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                    Spacer()
                }
            } else {
                List(filteredNotes, selection: $selectedNote) { note in
                    NoteListRow(note: note,
                                isSelected: selectedNote?.id == note.id,
                                onDelete: { deleteNote(note) })
                        .tag(note)
                }
                .listStyle(.sidebar)
            }
            
            Divider()
            
            // 新建按钮
            Button(action: createNote) {
                Label("新建笔记", systemImage: "square.and.pencil")
                    .font(.system(size: 13, weight: .medium))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            .foregroundStyle(.accent)
            .padding(12)
        }
    }
    
    // ── 编辑器区域
    func editorArea(note: Note) -> some View {
        VStack(spacing: 0) {
            // 格式工具栏
            FormatToolbar(textView: textViewRef)
            
            Divider()
            
            // 笔记头部（标题 + 元信息）
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .top, spacing: 12) {
                    // 标题输入
                    TextField("标题", text: Binding(
                        get: { note.title },
                        set: { newVal in
                            note.title = newVal
                            note.updatedAt = Date()
                            scheduleSave(note: note)
                        }
                    ))
                    .font(.system(size: 24, weight: .bold))
                    .textFieldStyle(.plain)
                    
                    Spacer()
                    
                    // 星标
                    Button {
                        note.isStarred.toggle()
                        try? context.save()
                    } label: {
                        Image(systemName: note.isStarred ? "star.fill" : "star")
                            .font(.system(size: 16))
                            .foregroundStyle(note.isStarred ? Color.accentGold : .secondary)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 28)
                .padding(.top, 24)
                
                // 元信息行
                HStack(spacing: 10) {
                    // 科目选择
                    Picker("", selection: Binding(
                        get: { note.subject },
                        set: { note.subject = $0; try? context.save() }
                    )) {
                        Text("数学").tag("math")
                        Text("英语").tag("english")
                        Text("408").tag("cs408")
                        Text("政治").tag("politics")
                        Text("其他").tag("general")
                    }
                    .pickerStyle(.menu)
                    .frame(width: 80)
                    
                    // 章节
                    TextField("章节（可选）", text: Binding(
                        get: { note.chapter },
                        set: { note.chapter = $0; scheduleSave(note: note) }
                    ))
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
                    .textFieldStyle(.plain)
                    .frame(maxWidth: 200)
                    
                    Spacer()
                    
                    // 修改时间
                    Text(note.updatedAt.formatted(.relative(presentation: .named)))
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                    
                    // 字数统计
                    Text("\(note.plainText.count) 字")
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundStyle(.tertiary)
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 8)
                
                Divider().padding(.horizontal, 28)
            }
            
            // 富文本编辑器
            RichTextEditor(
                attributedText: $attributedText
            ) { newAttrStr in
                // 内容变化时保存
                note.updateContent(newAttrStr)
                note.updatedAt = Date()
                try? context.save()
            }
            .padding(.horizontal, 20)
        }
    }
    
    // ── 空状态
    var emptyEditor: some View {
        VStack(spacing: 16) {
            Image(systemName: "square.and.pencil")
                .font(.system(size: 52, weight: .ultraLight))
                .foregroundStyle(.quaternary)
            Text("选择一篇笔记，或新建")
                .foregroundStyle(.secondary)
            Button("新建笔记", action: createNote)
                .buttonStyle(.borderedProminent)
                .keyboardShortcut("n", modifiers: .command)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // ── 操作函数
    
    func createNote() {
        let note = Note(subject: selectedSubject == "all" ? "cs408" : selectedSubject)
        context.insert(note)
        try? context.save()
        selectedNote = note
        attributedText = NSAttributedString()
    }
    
    func deleteNote(_ note: Note) {
        if selectedNote?.id == note.id {
            selectedNote = nil
            attributedText = NSAttributedString()
        }
        context.delete(note)
        try? context.save()
    }
    
    func scheduleSave(note: Note) {
        saveTask?.cancel()
        saveTask = Task {
            try? await Task.sleep(nanoseconds: 500_000_000)
            await MainActor.run {
                try? context.save()
            }
        }
    }
}

// ── 列表行
struct NoteListRow: View {
    let note: Note
    let isSelected: Bool
    let onDelete: () -> Void
    
    var subjectColor: Color {
        switch note.subject {
        case "math":     return .accentGold
        case "english":  return .accent
        case "cs408":    return .accentRed
        case "politics": return .accentGreen
        default:         return .secondary
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(spacing: 6) {
                // 科目色点
                Circle()
                    .fill(subjectColor)
                    .frame(width: 7, height: 7)
                
                Text(note.title.isEmpty ? "无标题" : note.title)
                    .font(.system(size: 13, weight: .medium))
                    .lineLimit(1)
                
                Spacer()
                
                if note.isStarred {
                    Image(systemName: "star.fill")
                        .font(.system(size: 9))
                        .foregroundStyle(.accentGold)
                }
            }
            
            Text(note.preview)
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .lineLimit(2)
            
            HStack {
                Text(note.subjectLabel)
                    .font(.system(size: 10, weight: .medium))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(subjectColor.opacity(0.12), in: Capsule())
                    .foregroundStyle(subjectColor)
                
                if !note.chapter.isEmpty {
                    Text(note.chapter)
                        .font(.system(size: 10))
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }
                
                Spacer()
                
                Text(note.updatedAt.formatted(.dateTime.month(.abbreviated).day()))
                    .font(.system(size: 10))
                    .foregroundStyle(.quaternary)
            }
        }
        .padding(.vertical, 4)
        .contextMenu {
            Button("删除", role: .destructive, action: onDelete)
        }
    }
}
```

---

## 第六步：更新侧边栏

在 `AppPage` enum 里：
1. 删除 `case notesManager` 和 `case notesEditor`（旧的两个）
2. 只保留一个：

```swift
case notes = "notes"

// title/icon/accentColor
case .notes: return ("笔记本", "note.text", Color.accent)
```

`SidebarView` groups 的「工具」里只留一个 `.notes`。

`ContentView` 路由：
```swift
case .notes: NotesView()
```

---

## 第七步：RichTextEditor 中暴露 textView 引用

在 `RichTextEditor` 里新增一个回调，把创建好的 `NSTextView` 传出去，供 `FormatToolbar` 使用：

```swift
// RichTextEditor 新增参数
var onTextViewReady: ((NSTextView) -> Void)? = nil

// 在 makeNSView 里，textView 配置完后：
DispatchQueue.main.async {
    onTextViewReady?(textView)
}
```

在 `NotesView.editorArea` 里：

```swift
RichTextEditor(
    attributedText: $attributedText,
    onTextViewReady: { tv in
        textViewRef = tv
    }
) { newAttrStr in
    note.updateContent(newAttrStr)
    note.updatedAt = Date()
    try? context.save()
}
```

---

## 编译检查清单

- [ ] 旧的「笔记管理」和「笔记编辑器」两个 AppPage case 已删除
- [ ] 侧边栏只有一个「笔记本」入口
- [ ] 左侧列表：按科目/星标过滤 + 搜索正常工作
- [ ] 右侧编辑器：点击笔记后正确加载 RTF 内容
- [ ] 工具栏：粗体/斜体/下划线 Cmd 快捷键生效
- [ ] 工具栏：颜色圆点点击后选中文字变色
- [ ] 工具栏：链接弹出输入 sheet，确认后插入蓝色下划线链接
- [ ] 工具栏：插入图片，图片嵌入正文显示
- [ ] 代码块：等宽字体 + 绿色文字 + 浅色背景
- [ ] 笔记内容自动保存（RTF 格式存 SwiftData）
- [ ] 字数统计实时更新
- [ ] 新建/删除笔记正常，删除后编辑区清空

---

*适用版本：Xcode 26.3 · macOS Tahoe 26.2*
*核心技术：NSTextView + NSAttributedString + RTFD 序列化*
