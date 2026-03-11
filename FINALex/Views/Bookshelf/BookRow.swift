//
//  BookRow.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI

struct BookRow: View {
    let book: PDFBook
    let isHovered: Bool
    let onOpen: () -> Void
    let onOpenWith: () -> Void
    let onPreview: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            // PDF 图标
            ZStack {
                RoundedRectangle(cornerRadius: 6, style: .continuous)
                    .fill(Color.red.opacity(0.15))
                    .overlay(
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .strokeBorder(Color.red.opacity(0.25), lineWidth: 0.5)
                    )
                Text("PDF")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(.red)
            }
            .frame(width: 36, height: 44)

            // 书名 + 元信息
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 8) {
                    Text(book.name)
                        .font(.system(size: 14, weight: .medium))
                        .lineLimit(2)

                    // 分类标签
                    HStack(spacing: 4) {
                        Image(systemName: book.category.icon)
                            .font(.system(size: 9))
                        Text(book.category.rawValue)
                            .font(.system(size: 10, weight: .medium))
                    }
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(book.category.color.opacity(0.15))
                    .foregroundColor(book.category.color)
                    .cornerRadius(4)
                }

                HStack(spacing: 10) {
                    Text(book.fileSize)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundColor(.secondary)

                    Text("·")
                        .foregroundColor(.secondary)
                        .font(.system(size: 11))

                    Text(book.modifiedDateString)
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            // 按钮区（hover 时显示）
            if isHovered {
                HStack(spacing: 8) {
                    // 预览（内置查看器）
                    Button(action: onPreview) {
                        Label("预览", systemImage: "eye.fill")
                            .font(.system(size: 12, weight: .medium))
                    }
                    .buttonStyle(.borderedProminent)

                    // 打开（用默认App）
                    Button(action: onOpen) {
                        Label("打开", systemImage: "doc.fill")
                            .font(.system(size: 12, weight: .medium))
                    }
                    .buttonStyle(.bordered)

                    // 打开方式（选择 App）
                    Button(action: onOpenWith) {
                        Label("打开方式", systemImage: "chevron.down")
                            .font(.system(size: 12, weight: .medium))
                    }
                    .buttonStyle(.bordered)
                }
                .transition(.opacity.combined(with: .move(edge: .trailing)))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(isHovered ? Color.gray.opacity(0.1) : .clear)
        }
        .contentShape(Rectangle())
        .onTapGesture(count: 2, perform: onPreview)
        .animation(.easeInOut(duration: 0.15), value: isHovered)
    }
}
