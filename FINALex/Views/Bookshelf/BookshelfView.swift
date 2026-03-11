//
//  BookshelfView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import AppKit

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

    // 智能分类
    var category: BookCategory {
        let lowercasedName = name.lowercased()

        // 计算机相关关键词
        if lowercasedName.contains("计算机") || lowercasedName.contains("408") ||
           lowercasedName.contains("数据结构") || lowercasedName.contains("算法") ||
           lowercasedName.contains("操作系统") || lowercasedName.contains("网络") ||
           lowercasedName.contains("组成原理") || lowercasedName.contains("computer") ||
           lowercasedName.contains("programming") || lowercasedName.contains("code") {
            return .computer
        }

        // 数学相关关键词
        if lowercasedName.contains("数学") || lowercasedName.contains("高数") ||
           lowercasedName.contains("线性代数") || lowercasedName.contains("概率") ||
           lowercasedName.contains("微积分") || lowercasedName.contains("math") ||
           lowercasedName.contains("calculus") || lowercasedName.contains("algebra") {
            return .math
        }

        // 英语相关关键词
        if lowercasedName.contains("英语") || lowercasedName.contains("english") ||
           lowercasedName.contains("词汇") || lowercasedName.contains("阅读") ||
           lowercasedName.contains("写作") || lowercasedName.contains("翻译") ||
           lowercasedName.contains("vocabulary") || lowercasedName.contains("grammar") {
            return .english
        }

        // 政治相关关键词
        if lowercasedName.contains("政治") || lowercasedName.contains("马克思") ||
           lowercasedName.contains("毛概") || lowercasedName.contains("思修") ||
           lowercasedName.contains("近代史") || lowercasedName.contains("politics") {
            return .politics
        }

        return .other
    }

    static func < (lhs: PDFBook, rhs: PDFBook) -> Bool {
        lhs.name.localizedCompare(rhs.name) == .orderedAscending
    }
}

enum BookCategory: String, CaseIterable {
    case computer = "计算机"
    case math = "数学"
    case english = "英语"
    case politics = "政治"
    case other = "其他"

    var color: Color {
        switch self {
        case .computer: return .purple
        case .math: return .blue
        case .english: return .green
        case .politics: return .red
        case .other: return .gray
        }
    }

    var icon: String {
        switch self {
        case .computer: return "cpu.fill"
        case .math: return "function"
        case .english: return "book.fill"
        case .politics: return "flag.fill"
        case .other: return "doc.fill"
        }
    }
}

struct BookshelfView: View {
    @AppStorage("bookshelfFolderBookmark") private var folderBookmarkData: Data = Data()

    @State private var books: [PDFBook] = []
    @State private var folderURL: URL? = nil
    @State private var searchText = ""
    @State private var isLoading = false
    @State private var sortByDate = false
    @State private var hoveredBook: UUID? = nil
    @State private var selectedBookForPreview: PDFBook? = nil
    @State private var selectedCategory: BookCategory? = nil

    var filteredBooks: [PDFBook] {
        let list = sortByDate
            ? books.sorted { $0.modifiedDate > $1.modifiedDate }
            : books.sorted()

        var filtered = list

        // 按分类筛选
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }

        // 按搜索词筛选
        if !searchText.isEmpty {
            filtered = filtered.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }

        return filtered
    }

    var body: some View {
        VStack(spacing: 0) {
            pageHeader

            Divider()

            if folderURL == nil && books.isEmpty {
                emptyState
            } else {
                toolbar

                Divider()

                if books.isEmpty && !isLoading {
                    noBooks
                } else {
                    bookList
                }
            }
        }
        .onAppear { onAppear() }
        .sheet(item: $selectedBookForPreview) { book in
            PDFViewerView(book: book)
        }
    }

    var pageHeader: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 4) {
                Text("本地书库")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                if let url = folderURL {
                    Text(url.path)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            Spacer()

            if !books.isEmpty {
                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(books.count) 本")
                        .font(.system(size: 22, weight: .bold, design: .monospaced))
                        .foregroundColor(.orange)
                    Text("PDF 教材")
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
            }

            Button(action: selectFolder) {
                Label(folderURL == nil ? "选择文件夹" : "更换文件夹", systemImage: "folder.badge.plus")
                    .font(.system(size: 13, weight: .medium))
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    var toolbar: some View {
        HStack(spacing: 12) {
            // 搜索框
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.secondary)
                TextField("搜索书名…", text: $searchText)
                    .textFieldStyle(.plain)
                if !searchText.isEmpty {
                    Button { searchText = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(8)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
            .frame(maxWidth: 280)

            // 分类筛选
            Menu {
                Button("全部") {
                    selectedCategory = nil
                }
                Divider()
                ForEach(BookCategory.allCases, id: \.self) { category in
                    Button(action: {
                        selectedCategory = category
                    }) {
                        Label(category.rawValue, systemImage: category.icon)
                    }
                }
            } label: {
                Label(selectedCategory?.rawValue ?? "全部分类", systemImage: selectedCategory?.icon ?? "square.grid.2x2")
                    .font(.system(size: 13))
            }
            .buttonStyle(.bordered)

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
            }
            .buttonStyle(.plain)
            .help("刷新书目列表")
        }
        .padding()
    }

    var bookList: some View {
        ScrollView {
            LazyVStack(spacing: 2) {
                ForEach(filteredBooks) { book in
                    BookRow(
                        book: book,
                        isHovered: hoveredBook == book.id,
                        onOpen: { openBook(book, with: nil) },
                        onOpenWith: { openBookWithMenu(book) },
                        onPreview: { selectedBookForPreview = book }
                    )
                    .onHover { hoveredBook = $0 ? book.id : nil }
                }
            }
            .padding()
        }
    }

    var emptyState: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "books.vertical")
                .font(.system(size: 60))
                .foregroundColor(.orange)

            VStack(spacing: 8) {
                Text("选择你的教材文件夹")
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("把存放 PDF 教材的文件夹告诉我就行")
                    .font(.body)
                    .foregroundColor(.secondary)
            }

            Button(action: selectFolder) {
                Label("选择文件夹", systemImage: "folder.badge.plus")
                    .font(.system(size: 14, weight: .semibold))
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    var noBooks: some View {
        VStack(spacing: 12) {
            Spacer()
            Image(systemName: "doc.questionmark")
                .font(.system(size: 40))
                .foregroundColor(.secondary)
            Text("这个文件夹里没有 PDF 文件")
                .font(.body)
                .foregroundColor(.secondary)
            Text("换一个文件夹试试")
                .font(.caption)
                .foregroundColor(.secondary)
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    func selectFolder() {
        let panel = NSOpenPanel()
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.allowsMultipleSelection = false
        panel.message = "选择存放 PDF 教材的文件夹"
        panel.prompt = "选择"

        panel.begin { response in
            guard response == .OK, let url = panel.url else { return }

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

    func openBookWithMenu(_ book: PDFBook) {
        let appURLs = LSCopyApplicationURLsForURL(book.url as CFURL, .all)?
            .takeRetainedValue() as? [URL] ?? []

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

                let icon = NSWorkspace.shared.icon(forFile: appURL.path)
                icon.size = NSSize(width: 16, height: 16)
                item.image = icon

                let handler = OpenWithHandler(bookURL: book.url, appURL: appURL)
                item.target = handler
                item.action = #selector(OpenWithHandler.open)
                objc_setAssociatedObject(item, &AssociatedKey.handler, handler, .OBJC_ASSOCIATION_RETAIN)

                menu.addItem(item)
            }
        }

        menu.addItem(.separator())

        let revealItem = NSMenuItem(title: "在 Finder 中显示", action: nil, keyEquivalent: "")
        let revealHandler = RevealInFinderHandler(url: book.url)
        revealItem.target = revealHandler
        revealItem.action = #selector(RevealInFinderHandler.reveal)
        objc_setAssociatedObject(revealItem, &AssociatedKey.reveal, revealHandler, .OBJC_ASSOCIATION_RETAIN)
        menu.addItem(revealItem)

        let mouseLocation = NSEvent.mouseLocation
        if let screen = NSScreen.main {
            let point = CGPoint(
                x: mouseLocation.x,
                y: screen.frame.height - mouseLocation.y
            )
            menu.popUp(positioning: nil, at: point, in: nil)
        }
    }

    func onAppear() {
        restoreFolder()
        if folderURL != nil { loadBooks() }
    }
}

private enum AssociatedKey {
    static var handler: UInt8 = 0
    static var reveal: UInt8 = 0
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

#Preview {
    BookshelfView()
}
