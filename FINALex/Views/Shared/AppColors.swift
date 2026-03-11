//
//  AppColors.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI

extension Color {
    static let accent = Color.blue
    static let accentGreen = Color.green
    static let accentGold = Color.orange
    static let accentPurple = Color.purple
    static let accentRed = Color.red
}

struct AppPage {
    let title: String
    let icon: String
    let accentColor: Color
}

extension NavigationItem {
    var pageInfo: AppPage {
        switch self {
        case .home:
            return AppPage(title: "首页", icon: "house.fill", accentColor: .accent)
        case .timeline:
            return AppPage(title: "备考时间线", icon: "calendar", accentColor: .accentPurple)
        case .todo:
            return AppPage(title: "待办事项", icon: "checklist", accentColor: .accentGold)
        case .ecnu:
            return AppPage(title: "华东师范大学", icon: "building.2.fill", accentColor: .accentGreen)
        case .math:
            return AppPage(title: "数学二", icon: "function", accentColor: .accent)
        case .english:
            return AppPage(title: "英语二", icon: "book.fill", accentColor: .accentGreen)
        case .cs408:
            return AppPage(title: "408 统考", icon: "cpu.fill", accentColor: .accentPurple)
        case .politics:
            return AppPage(title: "思想政治", icon: "flag.fill", accentColor: .accentRed)
        case .assistant:
            return AppPage(title: "AI 助手", icon: "sparkles", accentColor: .accentGreen)
        case .notes:
            return AppPage(title: "笔记本", icon: "note.text", accentColor: .accent)
        case .wrongAnswers:
            return AppPage(title: "错题本", icon: "exclamationmark.triangle.fill", accentColor: .accentRed)
        case .dailyCheckIn:
            return AppPage(title: "每日打卡", icon: "calendar.badge.checkmark", accentColor: .accentGreen)
        case .bookshelf:
            return AppPage(title: "本地书库", icon: "books.vertical.fill", accentColor: .accentGold)
        case .settings:
            return AppPage(title: "设置", icon: "gear", accentColor: .secondary)
        }
    }
}
