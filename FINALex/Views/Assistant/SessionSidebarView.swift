//
//  SessionSidebarView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import SwiftData

struct SessionSidebarView: View {
    let sessions: [ChatSession]
    let projects: [ChatProject]
    @Binding var selectedSession: ChatSession?
    let onNewChat: () -> Void
    let onDeleteSession: (ChatSession) -> Void

    @State private var searchText = ""
    @State private var showingProjectSheet = false

    var filteredSessions: [ChatSession] {
        if searchText.isEmpty {
            return sessions
        }
        return sessions.filter { $0.displayTitle.localizedCaseInsensitiveContains(searchText) }
    }

    var pinnedSessions: [ChatSession] {
        filteredSessions.filter { $0.isPinned }
    }

    var recentSessions: [ChatSession] {
        filteredSessions.filter { !$0.isPinned }
    }

    var groupedSessions: [(label: String, sessions: [ChatSession])] {
        let cal = Calendar.current
        let now = Date()
        let todayStart = cal.startOfDay(for: now)
        let yesterdayStart = cal.date(byAdding: .day, value: -1, to: todayStart)!
        let sevenDaysAgo = cal.date(byAdding: .day, value: -7, to: todayStart)!
        let thirtyDaysAgo = cal.date(byAdding: .day, value: -30, to: todayStart)!

        let base = recentSessions

        let today     = base.filter { $0.updatedAt >= todayStart }
        let yesterday = base.filter { $0.updatedAt >= yesterdayStart && $0.updatedAt < todayStart }
        let week      = base.filter { $0.updatedAt >= sevenDaysAgo && $0.updatedAt < yesterdayStart }
        let month     = base.filter { $0.updatedAt >= thirtyDaysAgo && $0.updatedAt < sevenDaysAgo }
        let older     = base.filter { $0.updatedAt < thirtyDaysAgo }

        return [
            ("今天",     today),
            ("昨天",     yesterday),
            ("过去 7 天", week),
            ("过去 30 天", month),
            ("更早",     older),
        ].filter { !$0.sessions.isEmpty }
    }

    var body: some View {
        VStack(spacing: 0) {
            // ── 顶部：新建对话按钮（固定，不随列表滚动）
            Button(action: onNewChat) {
                HStack(spacing: 8) {
                    Image(systemName: "square.and.pencil")
                        .font(.system(size: 13))
                    Text("新建对话")
                        .font(.system(size: 13, weight: .medium))
                    Spacer()
                    // 快捷键提示
                    Text("⌘N")
                        .font(.system(size: 10))
                        .foregroundStyle(.quaternary)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(Color.primary.opacity(0.07), in: RoundedRectangle(cornerRadius: 4))
                }
                .foregroundStyle(.primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
                )
                .padding(.horizontal, 10)
                .padding(.top, 10)
                .padding(.bottom, 6)
            }
            .buttonStyle(.plain)
            .keyboardShortcut("n", modifiers: .command)

            // ── 搜索框
            HStack(spacing: 6) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 11))
                    .foregroundStyle(.tertiary)
                TextField("搜索对话", text: $searchText)
                    .font(.system(size: 12))
                    .textFieldStyle(.plain)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(Color.primary.opacity(0.06), in: RoundedRectangle(cornerRadius: 8))
            .padding(.horizontal, 10)
            .padding(.bottom, 8)

            Divider()

            // ── 可滚动的对话列表
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // 置顶分组
                    if !pinnedSessions.isEmpty {
                        SectionHeader(title: "置顶")
                        ForEach(pinnedSessions) { session in
                            SessionRowView(
                                session: session,
                                isSelected: selectedSession?.id == session.id,
                                onSelect: { selectedSession = session },
                                onDelete: { onDeleteSession(session) }
                            )
                        }
                        Divider().padding(.vertical, 2).padding(.horizontal, 10)
                    }

                    // 按时间分组的近期对话
                    ForEach(groupedSessions, id: \.label) { group in
                        SectionHeader(title: group.label)
                        ForEach(group.sessions) { session in
                            SessionRowView(
                                session: session,
                                isSelected: selectedSession?.id == session.id,
                                onSelect: { selectedSession = session },
                                onDelete: { onDeleteSession(session) }
                            )
                        }
                    }

                    if sessions.isEmpty {
                        VStack(spacing: 8) {
                            Image(systemName: "bubble.left.and.bubble.right")
                                .font(.system(size: 28, weight: .ultraLight))
                                .foregroundStyle(.quaternary)
                            Text("还没有对话")
                                .font(.system(size: 12))
                                .foregroundStyle(.tertiary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 40)
                    }
                }
                .padding(.bottom, 8)
            }

            // 底部 Customize 栏（保持不变）
            Divider()

            Button(action: { showingProjectSheet = true }) {
                HStack(spacing: 6) {
                    Image(systemName: "folder.badge.plus")
                        .font(.system(size: 12))
                    Text("管理项目")
                        .font(.system(size: 12))
                }
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
        }
        .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))
        .sheet(isPresented: $showingProjectSheet) {
            ProjectManagementView()
        }
    }
}

// 分组标题组件
struct SectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(.secondary)
            .padding(.horizontal, 12)
            .padding(.top, 8)
            .padding(.bottom, 4)
    }
}

struct SessionRowView: View {
    @Bindable var session: ChatSession
    let isSelected: Bool
    let onSelect: () -> Void
    let onDelete: () -> Void

    @State private var isHovered = false
    @State private var isRenaming = false
    @State private var renameText = ""
    @Environment(\.modelContext) private var context

    var lastMessagePreview: String {
        guard let last = session.messages.last else { return "暂无消息" }
        let prefix = last.role == "user" ? "你：" : ""
        return prefix + String(last.content.prefix(45))
    }

    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 8) {
                // 图标
                Image(systemName: isSelected ? "bubble.left.fill" : "bubble.left")
                    .font(.system(size: 11))
                    .foregroundStyle(isSelected ? Color.accentColor : Color.secondary)
                    .frame(width: 16)

                // 标题 + 预览
                VStack(alignment: .leading, spacing: 2) {
                    if isRenaming {
                        TextField("对话名称", text: $renameText)
                            .font(.system(size: 13))
                            .textFieldStyle(.plain)
                            .onSubmit {
                                session.title = renameText
                                try? context.save()
                                isRenaming = false
                            }
                            .onExitCommand { isRenaming = false }
                    } else {
                        Text(session.displayTitle)
                            .font(.system(size: 13))
                            .lineLimit(1)
                            .foregroundStyle(isSelected ? .primary : .primary)
                    }

                    // 最后一条消息预览
                    Text(lastMessagePreview)
                        .font(.system(size: 11))
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }

                Spacer()

                // hover 或选中时显示 ... 菜单
                if isHovered || isSelected {
                    Menu {
                        Button {
                            renameText = session.displayTitle
                            isRenaming = true
                        } label: {
                            Label("重命名", systemImage: "pencil")
                        }

                        Button {
                            withAnimation { session.isPinned.toggle() }
                            try? context.save()
                        } label: {
                            Label(
                                session.isPinned ? "取消置顶" : "置顶",
                                systemImage: session.isPinned ? "pin.slash" : "pin.fill"
                            )
                        }

                        Divider()

                        Button(role: .destructive, action: onDelete) {
                            Label("删除对话", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .font(.system(size: 11))
                            .foregroundStyle(.secondary)
                            .frame(width: 22, height: 22)
                            .background(
                                isSelected
                                    ? Color.primary.opacity(0.1)
                                    : Color.primary.opacity(0.07),
                                in: RoundedRectangle(cornerRadius: 5)
                            )
                    }
                    .menuStyle(.borderlessButton)
                    .fixedSize()
                    .transition(.opacity.combined(with: .scale(scale: 0.8)))
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(
                isSelected
                    ? Color.primary.opacity(0.10)
                    : (isHovered ? Color.primary.opacity(0.05) : .clear),
                in: RoundedRectangle(cornerRadius: 8)
            )
            .padding(.horizontal, 6)
        }
        .buttonStyle(.plain)
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.12)) { isHovered = hovering }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: isSelected)
    }
}

struct ProjectManagementView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack {
                Text("项目管理")
                    .font(.title2)
            }
            .frame(width: 500, height: 400)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("关闭") { dismiss() }
                }
            }
        }
    }
}
