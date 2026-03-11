//
//  PDFViewerView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import PDFKit

struct PDFViewerView: View {
    let book: PDFBook
    @Environment(\.dismiss) private var dismiss
    @State private var currentPage: Int = 1
    @State private var totalPages: Int = 0
    @State private var searchText = ""
    @State private var scale: CGFloat = 1.0
    @State private var isFullScreen = false
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    var body: some View {
        VStack(spacing: 0) {
            // 工具栏（全屏时可隐藏）
            if !isFullScreen {
                toolbar
                Divider()
            }

            // PDF 内容
            ZStack(alignment: .topTrailing) {
                PDFKitView(
                    url: book.url,
                    currentPage: $currentPage,
                    totalPages: $totalPages,
                    searchText: $searchText,
                    scale: $scale
                )

                // 全屏时的浮动工具栏
                if isFullScreen {
                    floatingToolbar
                        .padding()
                }
            }
        }
        .frame(minWidth: 800, minHeight: 600)
    }

    var toolbar: some View {
        HStack {
            // 关闭按钮
            Button(action: { dismiss() }) {
                Label("关闭", systemImage: "xmark")
            }
            .buttonStyle(.bordered)

            Spacer()

            // 书名
            VStack(spacing: 2) {
                Text(book.name)
                    .font(.headline)
                    .lineLimit(1)
                Text("\(book.fileSize)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // 页码导航
            HStack(spacing: 12) {
                Button(action: previousPage) {
                    Image(systemName: "chevron.left")
                }
                .disabled(currentPage <= 1)

                Text("\(currentPage) / \(totalPages)")
                    .font(.system(size: 13, design: .monospaced))
                    .frame(minWidth: 80)

                Button(action: nextPage) {
                    Image(systemName: "chevron.right")
                }
                .disabled(currentPage >= totalPages)
            }
            .buttonStyle(.bordered)

            Divider()
                .frame(height: 20)

            // 缩放控制
            HStack(spacing: 8) {
                Button(action: { scale = max(0.5, scale - 0.25) }) {
                    Image(systemName: "minus.magnifyingglass")
                }
                .disabled(scale <= 0.5)

                Text("\(Int(scale * 100))%")
                    .font(.system(size: 12, design: .monospaced))
                    .frame(width: 50)

                Button(action: { scale = min(3.0, scale + 0.25) }) {
                    Image(systemName: "plus.magnifyingglass")
                }
                .disabled(scale >= 3.0)

                Button(action: { scale = 1.0 }) {
                    Text("重置")
                        .font(.system(size: 12))
                }
            }
            .buttonStyle(.bordered)

            Divider()
                .frame(height: 20)

            // 搜索
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.secondary)
                TextField("搜索文档...", text: $searchText)
                    .textFieldStyle(.plain)
                    .frame(width: 150)
                if !searchText.isEmpty {
                    Button(action: { searchText = "" }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(6)

            Divider()
                .frame(height: 20)

            // 用外部 App 打开
            Button(action: openInExternalApp) {
                Label("外部打开", systemImage: "arrow.up.forward.app")
            }
            .buttonStyle(.bordered)

            // 全屏按钮
            Button(action: { isFullScreen.toggle() }) {
                Image(systemName: isFullScreen ? "arrow.down.right.and.arrow.up.left" : "arrow.up.left.and.arrow.down.right")
            }
            .buttonStyle(.bordered)
            .help(isFullScreen ? "退出全屏" : "全屏")
        }
        .padding()
    }

    // 全屏时的浮动工具栏
    var floatingToolbar: some View {
        HStack(spacing: 12) {
            // 页码导航
            Button(action: previousPage) {
                Image(systemName: "chevron.left")
            }
            .disabled(currentPage <= 1)

            Text("\(currentPage) / \(totalPages)")
                .font(.system(size: 13, design: .monospaced))
                .frame(minWidth: 60)

            Button(action: nextPage) {
                Image(systemName: "chevron.right")
            }
            .disabled(currentPage >= totalPages)

            Divider()
                .frame(height: 20)

            // 缩放
            Button(action: { scale = max(0.5, scale - 0.25) }) {
                Image(systemName: "minus.magnifyingglass")
            }
            .disabled(scale <= 0.5)

            Button(action: { scale = min(3.0, scale + 0.25) }) {
                Image(systemName: "plus.magnifyingglass")
            }
            .disabled(scale >= 3.0)

            Divider()
                .frame(height: 20)

            // 退出全屏
            Button(action: { isFullScreen = false }) {
                Image(systemName: "arrow.down.right.and.arrow.up.left")
            }
            .help("退出全屏")

            // 关闭
            Button(action: { dismiss() }) {
                Image(systemName: "xmark")
            }
        }
        .padding(12)
        .background(.ultraThinMaterial)
        .cornerRadius(12)
        .shadow(radius: 10)
    }

    func previousPage() {
        if currentPage > 1 {
            currentPage -= 1
        }
    }

    func nextPage() {
        if currentPage < totalPages {
            currentPage += 1
        }
    }

    func openInExternalApp() {
        NSWorkspace.shared.open(book.url)
    }
}

// PDFKit 包装器
struct PDFKitView: NSViewRepresentable {
    let url: URL
    @Binding var currentPage: Int
    @Binding var totalPages: Int
    @Binding var searchText: String
    @Binding var scale: CGFloat

    func makeNSView(context: Context) -> PDFView {
        let pdfView = PDFView()
        pdfView.autoScales = true
        pdfView.displayMode = .singlePageContinuous
        pdfView.displayDirection = .vertical
        pdfView.minScaleFactor = 0.5
        pdfView.maxScaleFactor = 3.0

        if let document = PDFDocument(url: url) {
            pdfView.document = document
            DispatchQueue.main.async {
                totalPages = document.pageCount
            }
        }

        // 监听页面变化
        NotificationCenter.default.addObserver(
            forName: .PDFViewPageChanged,
            object: pdfView,
            queue: .main
        ) { _ in
            if let page = pdfView.currentPage,
               let document = pdfView.document {
                let pageIndex = document.index(for: page)
                currentPage = pageIndex + 1
            }
        }

        // 监听窗口大小变化，动态调整缩放
        NotificationCenter.default.addObserver(
            forName: NSView.frameDidChangeNotification,
            object: pdfView,
            queue: .main
        ) { _ in
            context.coordinator.adjustScaleForWindowSize(pdfView)
        }

        return pdfView
    }

    func updateNSView(_ pdfView: PDFView, context: Context) {
        // 更新页码
        if let document = pdfView.document,
           currentPage > 0 && currentPage <= document.pageCount {
            let page = document.page(at: currentPage - 1)
            if pdfView.currentPage != page {
                pdfView.go(to: page!)
            }
        }

        // 更新缩放
        pdfView.scaleFactor = scale

        // 更新搜索
        if !searchText.isEmpty {
            pdfView.document?.cancelFindString()
            pdfView.document?.beginFindString(searchText, withOptions: .caseInsensitive)
        } else {
            pdfView.document?.cancelFindString()
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    class Coordinator {
        func adjustScaleForWindowSize(_ pdfView: PDFView) {
            guard let page = pdfView.currentPage else { return }

            let viewWidth = pdfView.bounds.width
            let pageWidth = page.bounds(for: .mediaBox).width

            // 根据窗口宽度动态调整缩放，确保内容适配
            if viewWidth > 0 && pageWidth > 0 {
                let optimalScale = (viewWidth - 40) / pageWidth
                pdfView.scaleFactor = max(0.5, min(3.0, optimalScale))
            }
        }
    }
}

#Preview {
    if let url = Bundle.main.url(forResource: "sample", withExtension: "pdf") {
        PDFViewerView(book: PDFBook(url: url))
    } else {
        Text("No PDF available")
    }
}
