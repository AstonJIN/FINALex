//
//  ChatProject.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import Foundation
import SwiftData

@Model
final class ChatProject {
    var id: UUID
    var name: String
    var createdAt: Date
    var updatedAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}
