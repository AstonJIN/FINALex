//
//  TodoAttachment.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftData
import Foundation

enum AttachmentType: String, Codable {
    case image  = "image"
    case file   = "file"
    case photo  = "photo"   // 从相机拍摄（macOS 连续互通摄像头）
}

@Model
class TodoAttachment {
    var id: UUID
    var type: String                  // AttachmentType.rawValue
    var filename: String              // 原始文件名
    var storedPath: String            // 沙盒内存储路径（相对 AppSupport）
    var fileSize: Int64               // 字节数
    var createdAt: Date
    var todo: Todo?

    init(filename: String, storedPath: String, type: AttachmentType, fileSize: Int64 = 0) {
        self.id = UUID()
        self.filename = filename
        self.storedPath = storedPath
        self.type = type.rawValue
        self.fileSize = fileSize
        self.createdAt = Date()
    }

    var typeEnum: AttachmentType {
        AttachmentType(rawValue: type) ?? .file
    }

    var fileExtension: String {
        URL(fileURLWithPath: filename).pathExtension.lowercased()
    }

    var isImage: Bool {
        ["jpg", "jpeg", "png", "gif", "webp", "heic", "tiff"].contains(fileExtension)
    }

    var fileSizeString: String {
        ByteCountFormatter.string(fromByteCount: fileSize, countStyle: .file)
    }

    // 获取完整本地路径
    var localURL: URL? {
        guard let appSupport = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask
        ).first else { return nil }
        return appSupport
            .appendingPathComponent("FINALex/Attachments")
            .appendingPathComponent(storedPath)
    }
}
