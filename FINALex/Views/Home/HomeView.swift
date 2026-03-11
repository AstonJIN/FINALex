//
//  HomeView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(AppConfigStore.self) private var configStore
    @Query private var todos: [Todo]
    @Query private var notes: [Note]
    @Query private var wrongAnswers: [WrongAnswer]
    @State private var daysLeft = 0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                // 页面标题（直接在背景上，无卡片）
                VStack(alignment: .leading, spacing: 6) {
                    Text("考研知识库")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.primary)

                    Text("\(configStore.config.school.name) · \(configStore.config.school.majorName) (\(configStore.config.school.majorCode))")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                }

                // 倒计时
                countdownSection

                // 统计三格
                statsGrid

                // 今日待办
                todayTodos
            }
            .padding(36)
        }
        .onAppear { updateCountdown() }
    }

    // 倒计时区块
    var countdownSection: some View {
        VStack(spacing: 6) {
            Text("距离考研还有")
                .font(.system(size: 13))
                .foregroundStyle(.secondary)

            Text("\(daysLeft)")
                .font(.system(size: 88, weight: .black, design: .monospaced))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.primary, Color.red],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .shadow(color: Color.red.opacity(0.3), radius: 24)
                .contentTransition(.numericText())

            Text("天")
                .font(.system(size: 18))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 44)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
    }

    // 统计三格
    var statsGrid: some View {
        HStack(spacing: 12) {
            StatsCard(icon: "note.text", value: notes.count, label: "笔记总数", color: .accent)
            StatsCard(icon: "checkmark.circle", value: todos.filter { !$0.isCompleted }.count, label: "待办事项", color: .accentGreen)
            StatsCard(icon: "exclamationmark.triangle", value: wrongAnswers.count, label: "错题本", color: .accentGold)
        }
    }

    // 今日待办
    var todayTodos: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("今日从这里开始")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.secondary)
                .tracking(1.5)
                .textCase(.uppercase)

            if todos.filter({ !$0.isCompleted }).isEmpty {
                Text("暂无待办事项")
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                    .padding(.vertical, 20)
            } else {
                VStack(spacing: 2) {
                    ForEach(todos.filter { !$0.isCompleted }.prefix(5)) { todo in
                        HStack(spacing: 12) {
                            Circle()
                                .fill(.secondary.opacity(0.3))
                                .frame(width: 6, height: 6)
                            Text(todo.title)
                                .font(.system(size: 14))
                                .foregroundStyle(.primary)
                            Spacer()
                        }
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background {
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(.primary.opacity(0.04))
                        }
                    }
                }
            }
        }
    }

    func updateCountdown() {
        withAnimation(.easeOut) {
            daysLeft = max(0, Calendar.current.dateComponents([.day], from: Date(), to: configStore.config.user.examDate).day ?? 0)
        }
    }
}

// 统计卡片（.regularMaterial 衬底）
struct StatsCard: View {
    let icon: String
    let value: Int
    let label: String
    let color: Color
    @State private var isHovered = false

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundStyle(color)
                .shadow(color: color.opacity(isHovered ? 0.9 : 0.5), radius: isHovered ? 10 : 5)

            Text("\(value)")
                .font(.system(size: 28, weight: .bold, design: .monospaced))
                .foregroundStyle(.primary)
                .contentTransition(.numericText())

            Text(label)
                .font(.system(size: 12))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 26)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
        .scaleEffect(isHovered ? 1.02 : 1.0)
        .onHover { isHovered = $0 }
        .animation(.spring(response: 0.35, dampingFraction: 0.75), value: isHovered)
    }
}

#Preview {
    HomeView()
        .modelContainer(for: [Note.self, Todo.self, WrongAnswer.self], inMemory: true)
}
