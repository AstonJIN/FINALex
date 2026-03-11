//
//  AttachmentFileRow.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI

struct AttachmentFileRow: View {
    let attachment: TodoAttachment
    let onRemove: () -> Void

    @State private var isHovered = false

    var fileIcon: String {
        switch attachment.fileExtension {
        case "pdf":         return "doc.fill"
        case "docx","doc":  return "doc.text.fill"
        case "xlsx","xls":  return "tablecells.fill"
        case "pptx","ppt":  return "rectangle.stack.fill"
        case "zip","rar":   return "archivebox.fill"
        case "mp4","mov":   return "video.fill"
        case "mp3","m4a":   return "music.note"
        default:            return "doc.fill"
        }
    }

    var fileIconColor: Color {
        switch attachment.fileExtension {
        case "pdf":         return .red
        case "docx","doc":  return .blue
        case "xlsx","xls":  return .green
        case "pptx","ppt":  return .orange
        default:            return .secondary
        }
    }

    var body: some View {
        HStack(spacing: 10) {
            // 文件图标
            Image(systemName: fileIcon)
                .font(.system(size: 20))
                .foregroundStyle(fileIconColor)
                .frame(width: 28)

            // 文件信息
            VStack(alignment: .leading, spacing: 2) {
                Text(attachment.filename)
                    .font(.system(size: 13))
                    .lineLimit(1)
                Text(attachment.fileSizeString)
                    .font(.system(size: 11))
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // 操作按钮（hover 时）
            if isHovered {
                HStack(spacing: 6) {
                    Button {
                        AttachmentService.shared.openAttachment(attachment)
                    } label: {
                        Image(systemName: "arrow.up.right.square")
                            .font(.system(size: 12))
                            .foregroundStyle(Color.accentColor)
                    }
                    .buttonStyle(.plain)
                    .help("打开")

                    Button(action: onRemove) {
                        Image(systemName: "trash")
                            .font(.system(size: 12))
                            .foregroundStyle(.red)
                    }
                    .buttonStyle(.plain)
                    .help("删除")
                }
                .transition(.opacity)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(isHovered ? Color.primary.opacity(0.04) : .clear, in: RoundedRectangle(cornerRadius: 8))
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.12), value: isHovered)
        .contextMenu {
            Button("打开") { AttachmentService.shared.openAttachment(attachment) }
            Button("在 Finder 中显示") { AttachmentService.shared.revealInFinder(attachment) }
            Divider()
            Button("删除", role: .destructive, action: onRemove)
        }
    }
}
