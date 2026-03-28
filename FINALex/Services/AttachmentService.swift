//
//  AttachmentService.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import Foundation
#if os(macOS)
import AppKit
#elseif os(iOS)
import UIKit
#endif

class AttachmentService {
    static let shared = AttachmentService()

    private var attachmentsDirectory: URL {
        let appSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask
        ).first!
        let dir = appSupport.appendingPathComponent("FINALex/Attachments")
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    // 从用户选择的 URL 复制到 App 沙盒
    func copyFile(from sourceURL: URL) -> TodoAttachment? {
        let filename = sourceURL.lastPathComponent
        let uniqueName = "\(UUID().uuidString)_\(filename)"
        let dest = attachmentsDirectory.appendingPathComponent(uniqueName)

        do {
            try FileManager.default.copyItem(at: sourceURL, to: dest)
            let attrs = try FileManager.default.attributesOfItem(atPath: dest.path)
            let size = attrs[.size] as? Int64 ?? 0

            let isImage = ["jpg","jpeg","png","gif","webp","heic","tiff"]
                .contains(sourceURL.pathExtension.lowercased())

            return TodoAttachment(
                filename: filename,
                storedPath: uniqueName,
                type: isImage ? .image : .file,
                fileSize: size
            )
        } catch {
            print("Copy attachment error: \(error)")
            return nil
        }
    }

    // 删除附件文件
    func deleteAttachment(_ attachment: TodoAttachment) {
        guard let url = attachment.localURL else { return }
        try? FileManager.default.removeItem(at: url)
    }

    #if os(macOS)
    // 打开文件（用系统默认 App）
    func openAttachment(_ attachment: TodoAttachment) {
        guard let url = attachment.localURL else { return }
        NSWorkspace.shared.open(url)
    }

    // 在 Finder 中显示
    func revealInFinder(_ attachment: TodoAttachment) {
        guard let url = attachment.localURL else { return }
        NSWorkspace.shared.activateFileViewerSelecting([url])
    }
    #elseif os(iOS)
    // iOS 版本：使用 UIDocumentInteractionController 或 share sheet
    func openAttachment(_ attachment: TodoAttachment) {
        // iOS implementation would use UIDocumentInteractionController
        // For now, just a placeholder
        guard let url = attachment.localURL else { return }
        print("Open attachment on iOS: \(url)")
    }

    func revealInFinder(_ attachment: TodoAttachment) {
        // iOS doesn't have Finder, this is a no-op
        print("Reveal in Finder not available on iOS")
    }
    #endif
}
