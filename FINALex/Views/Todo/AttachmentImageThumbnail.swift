//
//  AttachmentImageThumbnail.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI

struct AttachmentImageThumbnail: View {
    let attachment: TodoAttachment
    let onRemove: () -> Void

    @State private var isHovered = false
    @State private var nsImage: NSImage? = nil

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Group {
                if let img = nsImage {
                    Image(nsImage: img)
                        .resizable()
                        .scaledToFill()
                } else {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.primary.opacity(0.05))
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundStyle(.tertiary)
                        )
                }
            }
            .frame(height: 90)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .strokeBorder(Color.primary.opacity(0.1), lineWidth: 0.5)
            )
            .onTapGesture {
                AttachmentService.shared.openAttachment(attachment)
            }

            // 删除按钮（hover 时显示）
            if isHovered {
                Button(action: onRemove) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(.white)
                        .shadow(radius: 2)
                }
                .buttonStyle(.plain)
                .padding(4)
                .transition(.opacity)
            }
        }
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
        .onAppear { loadImage() }
        .contextMenu {
            Button("打开") { AttachmentService.shared.openAttachment(attachment) }
            Button("在 Finder 中显示") { AttachmentService.shared.revealInFinder(attachment) }
            Divider()
            Button("删除", role: .destructive, action: onRemove)
        }
    }

    func loadImage() {
        guard let url = attachment.localURL else { return }
        Task.detached(priority: .userInitiated) {
            let img = NSImage(contentsOf: url)
            await MainActor.run { nsImage = img }
        }
    }
}
