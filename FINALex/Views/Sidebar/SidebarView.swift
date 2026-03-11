//
//  SidebarView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI

struct SidebarView: View {
    @Binding var selectedItem: NavigationItem?

    var body: some View {
        VStack(spacing: 0) {
            // 标题区域
            HStack {
                Text("考研知识库")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.primary)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 20)

            // 导航项目
            ScrollView {
                VStack(spacing: 24) {
                    sidebarSection(title: "主页", items: [.home, .timeline, .todo])
                    sidebarSection(title: "目标院校", items: [.ecnu])
                    sidebarSection(title: "考试科目", items: [.math, .english, .cs408, .politics])
                    sidebarSection(title: "工具", items: [.assistant, .notes, .wrongAnswers, .dailyCheckIn, .bookshelf])
                    sidebarSection(title: "", items: [.settings])
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 20)
            }
        }
        .background(.ultraThinMaterial)
    }

    @ViewBuilder
    private func sidebarSection(title: String, items: [NavigationItem]) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            if !title.isEmpty {
                Text(title)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(.tertiary)
                    .tracking(1.2)
                    .textCase(.uppercase)
                    .padding(.horizontal, 10)
                    .padding(.bottom, 4)
            }

            ForEach(items, id: \.self) { item in
                SidebarItem(
                    page: item.pageInfo,
                    isSelected: selectedItem == item,
                    action: { selectedItem = item }
                )
            }
        }
    }
}

struct SidebarItem: View {
    let page: AppPage
    let isSelected: Bool
    let action: () -> Void
    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: page.icon)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.primary)
                    .frame(width: 18)

                Text(page.title)
                    .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                    .foregroundStyle(.primary)

                Spacer()

                // GLM 标签示例（仅 AI 助手显示）
                if page.title == "AI 助手" {
                    if #available(macOS 26.0, *) {
                        Text("GLM")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(.green)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .glassEffect(.regular.tint(.green), in: .capsule)
                    } else {
                        Text("GLM")
                            .font(.system(size: 9, weight: .bold))
                            .foregroundStyle(.green)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(.green.opacity(0.2), in: Capsule())
                    }
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(Color.primary.opacity(0.12))
                } else if isHovered {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(Color.primary.opacity(0.06))
                }
            }
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
        .animation(.spring(response: 0.3), value: isSelected)
    }
}

#Preview {
    NavigationSplitView {
        SidebarView(selectedItem: .constant(.home))
    } detail: {
        Text("Detail View")
    }
}
