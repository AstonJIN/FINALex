# 附加模块：本地 PDF 书库
# 追加到 XCODE_BUILD_PROMPT.md，作为第十四步执行

---

## 第十四步：本地 PDF 书库页面

### 功能需求

1. 扫描用户指定的本地文件夹，列出所有 PDF 文件
2. 显示书名（文件名去掉 .pdf 后缀）、文件大小、修改时间
3. 点击书目后弹出菜单，可以选择用电脑已有的任意 App 打开
4. 支持手动添加文件夹路径（通过 NSOpenPanel 选择文件夹）
5. 路径持久化存储（AppStorage），重启 App 后记住上次选择的文件夹

---

### 在 SidebarView 添加入口

在"其他"分组里加入书库：

```swift
// 在 groups 数组里，"其他" 改为：
("其他", [.interview, .resources, .bookshelf]),
```

在 `AppPage` enum 加：

```swift
case bookshelf = "bookshelf"

// title
case .bookshelf: return "本地书库"

// icon
case .bookshelf: return "books.vertical.fill"

// accentColor
case .bookshelf: return .accentGold
```

在 `ContentView` 的 switch 里加：

```swift
case .bookshelf: BookshelfView()
```

---

### `Views/Bookshelf/BookshelfView.swift`

```swift
import SwiftUI
import AppKit
import QuickLookUI

struct PDFBook: Identifiable, Comparable {
    let id = UUID()
    let url: URL
    var name: String { url.deletingPathExtension().lastPathComponent }
    var fileSize: String {
        let bytes = (try? url.resourceValues(forKeys: [.fileSizeKey]))?.fileSize ?? 0
        return ByteCountFormatter.string(fromByteCount: Int64(bytes), countStyle: .file)
    }
    var modifiedDate: Date {
        (try? url.resourceValues(forKeys: [.contentModificationDateKey]))?.contentModificationDate ?? Date()
    }
    var modifiedDateString: String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .none
        f.locale = Locale(identifier: "zh_CN")
        return f.string(from: modifiedDate)
    }
    
    static func < (lhs: PDFBook, rhs: PDFBook) -> Bool {
        lhs.name.localizedCompare(rhs.name) == .orderedAscending
    }
}

struct BookshelfView: View {
    // 持久化存储文件夹路径（bookmark data，安全范围书签）
    @AppStorage("bookshelfFolderBookmark") private var folderBookmarkData: Data = Data()
    
    @State private var books: [PDFBook] = []
    @State private var folderURL: URL? = nil
    @State private var searchText = ""
    @State private var isLoading = false
    @State private var sortByDate = false
    @State private var hoveredBook: UUID? = nil
    
    var filteredBooks: [PDFBook] {
        let list = sortByDate
            ? books.sorted { $0.modifiedDate > $1.modifiedDate }
            : books.sorted()
        if searchText.isEmpty { return list }
        return list.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 页面头部
            pageHeader
            
            Divider().background(Color.white.opacity(0.07))
            
            if folderURL == nil && books.isEmpty {
                // 未选择文件夹
                emptyState
            } else {
                // 工具栏
                toolbar
                
                Divider().background(Color.white.opacity(0.07))
                
                // 书目列表
                if books.isEmpty && !isLoading {
                    noBooks
                } else {
                    bookList
                }
            }
        }
    }
    
    // ── 页面头部
    var pageHeader: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 4) {
                Text("本地书库")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .tracking(-0.5)
                if let url = folderURL {
                    Text(url.path)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundStyle(.textTertiary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            Spacer()
            
            // 统计
            if !books.isEmpty {
                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(books.count) 本")
                        .font(.system(size: 22, weight: .bold, design: .monospaced))
                        .foregroundStyle(.accentGold)
                    Text("PDF 教材")
                        .font(.system(size: 11))
                        .foregroundStyle(.textTertiary)
                }
            }
            
            // 选择文件夹按钮
            Button(action: selectFolder) {
                Label(folderURL == nil ? "选择文件夹" : "更换文件夹", systemImage: "folder.badge.plus")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(Color.accent.opacity(0.22))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .strokeBorder(Color.accent.opacity(0.4), lineWidth: 0.6)
                            )
                    }
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 36)
        .padding(.top, 36)
        .padding(.bottom, 20)
    }
    
    // ── 工具栏（搜索 + 排序）
    var toolbar: some View {
        HStack(spacing: 12) {
            // 搜索框
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 12))
                    .foregroundStyle(.textTertiary)
                TextField("搜索书名…", text: $searchText)
                    .font(.system(size: 13))
                    .foregroundStyle(.white)
                    .textFieldStyle(.plain)
                if !searchText.isEmpty {
                    Button { searchText = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 12))
                            .foregroundStyle(.textTertiary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(Color.white.opacity(0.06))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .strokeBorder(Color.white.opacity(0.1), lineWidth: 0.6)
                    )
            }
            .frame(maxWidth: 280)
            
            Spacer()
            
            // 排序切换
            Picker("排序", selection: $sortByDate) {
                Text("按名称").tag(false)
                Text("按时间").tag(true)
            }
            .pickerStyle(.segmented)
            .frame(width: 140)
            
            // 刷新按钮
            Button(action: loadBooks) {
                Image(systemName: "arrow.clockwise")
                    .font(.system(size: 13))
                    .foregroundStyle(.textSecondary)
            }
            .buttonStyle(.plain)
            .help("刷新书目列表")
        }
        .padding(.horizontal, 36)
        .padding(.vertical, 12)
    }
    
    // ── 书目列表
    var bookList: some View {
        ScrollView {
            LazyVStack(spacing: 2) {
                ForEach(filteredBooks) { book in
                    BookRow(
                        book: book,
                        isHovered: hoveredBook == book.id,
                        onOpen: { openBook(book, with: nil) },
                        onOpenWith: { openBookWithMenu(book) }
                    )
                    .onHover { hoveredBook = $0 ? book.id : nil }
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
        }
    }
    
    // ── 空状态：未选择文件夹
    var emptyState: some View {
        VStack(spacing: 24) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(Color.accentGold.opacity(0.1))
                    .frame(width: 80, height: 80)
                Image(systemName: "books.vertical")
                    .font(.system(size: 34, weight: .light))
                    .foregroundStyle(
                        LinearGradient(colors: [.accentGold, .accent],
                                       startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
            }
            
            VStack(spacing: 8) {
                Text("选择你的教材文件夹")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
                Text("936 MB，18个文件。把那个文件夹告诉我就行。")
                    .font(.system(size: 14))
                    .foregroundStyle(.textSecondary)
            }
            
            Button(action: selectFolder) {
                Label("选择文件夹", systemImage: "folder.badge.plus")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(
                                LinearGradient(colors: [.accent, Color(red:0,green:0.38,blue:0.9)],
                                               startPoint: .topLeading, endPoint: .bottomTrailing)
                            )
                            .shadow(color: .accent.opacity(0.4), radius: 12, y: 4)
                    }
            }
            .buttonStyle(.plain)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // ── 空状态：文件夹内无PDF
    var noBooks: some View {
        VStack(spacing: 12) {
            Spacer()
            Image(systemName: "doc.questionmark")
                .font(.system(size: 40, weight: .light))
                .foregroundStyle(.textTertiary)
            Text("这个文件夹里没有 PDF 文件")
                .font(.system(size: 16))
                .foregroundStyle(.textSecondary)
            Text("换一个文件夹试试")
                .font(.system(size: 13))
                .foregroundStyle(.textTertiary)
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // ── 逻辑函数
    
    func selectFolder() {
        let panel = NSOpenPanel()
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.allowsMultipleSelection = false
        panel.message = "选择存放 PDF 教材的文件夹"
        panel.prompt = "选择"
        
        panel.begin { response in
            guard response == .OK, let url = panel.url else { return }
            
            // 保存安全范围书签（允许 App 沙盒访问）
            if let bookmark = try? url.bookmarkData(
                options: .withSecurityScope,
                includingResourceValuesForKeys: nil,
                relativeTo: nil
            ) {
                folderBookmarkData = bookmark
            }
            
            folderURL = url
            loadBooks()
        }
    }
    
    func restoreFolder() {
        guard !folderBookmarkData.isEmpty else { return }
        var isStale = false
        if let url = try? URL(
            resolvingBookmarkData: folderBookmarkData,
            options: .withSecurityScope,
            relativeTo: nil,
            bookmarkDataIsStale: &isStale
        ) {
            _ = url.startAccessingSecurityScopedResource()
            folderURL = url
        }
    }
    
    func loadBooks() {
        guard let folder = folderURL else { return }
        isLoading = true
        
        Task.detached(priority: .userInitiated) {
            let fm = FileManager.default
            let contents = (try? fm.contentsOfDirectory(
                at: folder,
                includingPropertiesForKeys: [
                    .fileSizeKey,
                    .contentModificationDateKey,
                    .isRegularFileKey
                ],
                options: [.skipsHiddenFiles]
            )) ?? []
            
            let pdfs = contents
                .filter { $0.pathExtension.lowercased() == "pdf" }
                .map { PDFBook(url: $0) }
            
            await MainActor.run {
                books = pdfs
                isLoading = false
            }
        }
    }
    
    // 用默认 App 打开
    func openBook(_ book: PDFBook, with appURL: URL?) {
        if let appURL {
            NSWorkspace.shared.open(
                [book.url],
                withApplicationAt: appURL,
                configuration: NSWorkspace.OpenConfiguration()
            )
        } else {
            NSWorkspace.shared.open(book.url)
        }
    }
    
    // 弹出系统「打开方式」菜单
    func openBookWithMenu(_ book: PDFBook) {
        // 获取所有能打开 PDF 的 App
        let appURLs = LSCopyApplicationURLsForURL(book.url as CFURL, .all)?
            .takeRetainedValue() as? [URL] ?? []
        
        // 构建 NSMenu
        let menu = NSMenu()
        
        if appURLs.isEmpty {
            let item = NSMenuItem(title: "没有找到可用的 App", action: nil, keyEquivalent: "")
            item.isEnabled = false
            menu.addItem(item)
        } else {
            for appURL in appURLs {
                let appName = appURL.deletingPathExtension().lastPathComponent
                let item = NSMenuItem(
                    title: appName,
                    action: #selector(NSApplication.sendAction(_:to:from:)),
                    keyEquivalent: ""
                )
                item.representedObject = (book.url, appURL)
                
                // 获取 App 图标
                let icon = NSWorkspace.shared.icon(forFile: appURL.path)
                icon.size = NSSize(width: 16, height: 16)
                item.image = icon
                
                // 用 target-action 模式
                let handler = OpenWithHandler(bookURL: book.url, appURL: appURL)
                item.target = handler
                item.action = #selector(OpenWithHandler.open)
                // retain handler
                objc_setAssociatedObject(item, &AssociatedKey.handler, handler, .OBJC_ASSOCIATION_RETAIN)
                
                menu.addItem(item)
            }
        }
        
        menu.addItem(.separator())
        
        // "在 Finder 中显示"
        let revealItem = NSMenuItem(title: "在 Finder 中显示", action: nil, keyEquivalent: "")
        let revealHandler = RevealInFinderHandler(url: book.url)
        revealItem.target = revealHandler
        revealItem.action = #selector(RevealInFinderHandler.reveal)
        objc_setAssociatedObject(revealItem, &AssociatedKey.reveal, revealHandler, .OBJC_ASSOCIATION_RETAIN)
        menu.addItem(revealItem)
        
        // 在鼠标位置弹出菜单
        let mouseLocation = NSEvent.mouseLocation
        if let screen = NSScreen.main {
            let point = CGPoint(
                x: mouseLocation.x,
                y: screen.frame.height - mouseLocation.y
            )
            menu.popUp(positioning: nil, at: point, in: nil)
        }
    }
    
    // App 启动时恢复文件夹
    func onAppear() {
        restoreFolder()
        if folderURL != nil { loadBooks() }
    }
}

// ── 辅助类（用于 NSMenu target-action）

private enum AssociatedKey {
    static var handler = "handler"
    static var reveal  = "reveal"
}

@objc private class OpenWithHandler: NSObject {
    let bookURL: URL
    let appURL: URL
    init(bookURL: URL, appURL: URL) {
        self.bookURL = bookURL
        self.appURL  = appURL
    }
    @objc func open() {
        NSWorkspace.shared.open(
            [bookURL],
            withApplicationAt: appURL,
            configuration: NSWorkspace.OpenConfiguration()
        )
    }
}

@objc private class RevealInFinderHandler: NSObject {
    let url: URL
    init(url: URL) { self.url = url }
    @objc func reveal() {
        NSWorkspace.shared.activateFileViewerSelecting([url])
    }
}
```

---

### `Views/Bookshelf/BookRow.swift`

```swift
import SwiftUI

struct BookRow: View {
    let book: PDFBook
    let isHovered: Bool
    let onOpen: () -> Void
    let onOpenWith: () -> Void
    
    var body: some View {
        HStack(spacing: 14) {
            // PDF 图标
            ZStack {
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .fill(Color.accentRed.opacity(0.15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .strokeBorder(Color.accentRed.opacity(0.25), lineWidth: 0.5)
                    )
                Text("PDF")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundStyle(.accentRed)
            }
            .frame(width: 36, height: 44)
            
            // 书名 + 元信息
            VStack(alignment: .leading, spacing: 3) {
                Text(book.name)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                
                HStack(spacing: 10) {
                    Text(book.fileSize)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundStyle(.textTertiary)
                    
                    Text("·")
                        .foregroundStyle(.textTertiary)
                        .font(.system(size: 11))
                    
                    Text(book.modifiedDateString)
                        .font(.system(size: 11))
                        .foregroundStyle(.textTertiary)
                }
            }
            
            Spacer()
            
            // 按钮区（hover 时显示）
            if isHovered {
                HStack(spacing: 8) {
                    // 打开（用默认App）
                    Button(action: onOpen) {
                        Label("打开", systemImage: "doc.fill")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(Color.accent.opacity(0.25))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                                            .strokeBorder(Color.accent.opacity(0.4), lineWidth: 0.5)
                                    )
                            }
                    }
                    .buttonStyle(.plain)
                    
                    // 打开方式（选择 App）
                    Button(action: onOpenWith) {
                        Label("打开方式", systemImage: "chevron.down")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(.textSecondary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(Color.white.opacity(0.07))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                                            .strokeBorder(Color.white.opacity(0.12), lineWidth: 0.5)
                                    )
                            }
                    }
                    .buttonStyle(.plain)
                }
                .transition(.opacity.combined(with: .move(edge: .trailing)))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(isHovered ? Color.white.opacity(0.05) : .clear)
        }
        .contentShape(Rectangle())
        .onTapGesture(count: 2, perform: onOpen)  // 双击直接打开
        .animation(.easeInOut(duration: 0.15), value: isHovered)
    }
}
```

---

### App 权限配置（Info.plist / Entitlements）

在 Xcode 项目的 Signing & Capabilities 里：

```
✅ App Sandbox → 开启
✅ File Access → User Selected File → Read/Write
✅ （可选）如需访问 Downloads 文件夹：Downloads Folder → Read Only
```

如果不用 App Sandbox（本地开发调试），以上可以忽略。

在 `BookshelfView` 的 `.onAppear` 里调用初始化：

```swift
.onAppear { onAppear() }
```

---

### 关键技术说明

**安全范围书签（Security-Scoped Bookmark）**
macOS 沙盒 App 无法直接访问用户选择的文件夹，需要用 `bookmarkData(options: .withSecurityScope)` 把路径保存成书签，下次启动时用 `URL(resolvingBookmarkData:options: .withSecurityScope)` 恢复访问权限。

**`LSCopyApplicationURLsForURL`**
Core Services 框架的 API，传入一个文件 URL，返回系统上所有能打开这个文件格式的 App URL 列表。这就是系统「打开方式」菜单的数据来源，和 Finder 右键菜单完全一致。

**双击打开 vs 按钮打开**
- 双击 → `NSWorkspace.shared.open(url)`，用系统默认 App
- 点击「打开方式」→ 弹出 NSMenu，列出所有可用 App，点击后调用 `open(_:withApplicationAt:configuration:)`

---

*追加日期：2026年3月*
