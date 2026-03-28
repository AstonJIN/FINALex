//
//  HomeTab.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct HomeTab: View {
    @Environment(AppConfigStore.self) private var store
    @Query(sort: \Todo.createdAt, order: .reverse) private var todos: [Todo]
    @Query(sort: \Note.updatedAt, order: .reverse) private var notes: [Note]
    @Query(sort: \WrongAnswer.createdAt, order: .reverse) private var wrongAnswers: [WrongAnswer]
    @Query(sort: \DailyLog.date, order: .reverse) private var dailyLogs: [DailyLog]

    var todayTodos: [Todo] {
        todos.filter { !$0.isCompleted }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // 倒计时卡片
                    CountdownCard()

                    // 今日概览
                    TodayOverviewRow(
                        completedCount: todos.filter { $0.isCompleted && Calendar.current.isDateInToday($0.completedAt ?? .distantPast) }.count,
                        studyMinutes: dailyLogs.first(where: { Calendar.current.isDateInToday($0.date) })?.studyMinutes ?? 0,
                        streakDays: calculateStreakDays(),
                        wrongAnswersCount: wrongAnswers.filter { !$0.isResolved }.count
                    )

                    // 今日待办
                    TodayTodoCard(todos: Array(todayTodos.prefix(5)))

                    // 快捷打卡
                    QuickCheckInCard()

                    // 各科进度
                    SubjectProgressCard(notes: notes, wrongAnswers: wrongAnswers)

                    // 激励语
                    MotivationCard()
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 24)
            }
            .navigationTitle("FINALex")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink(destination: iOSSettingsView()) {
                        Image(systemName: "gearshape.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .background(Color(.systemGroupedBackground))
        }
    }

    func calculateStreakDays() -> Int {
        let sortedLogs = dailyLogs.sorted { $0.date > $1.date }
        var streak = 0
        var currentDate = Calendar.current.startOfDay(for: Date())

        for log in sortedLogs {
            let logDate = Calendar.current.startOfDay(for: log.date)
            if logDate == currentDate {
                streak += 1
                currentDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate)!
            } else {
                break
            }
        }
        return streak
    }
}

struct CountdownCard: View {
    @Environment(AppConfigStore.self) private var store

    var daysLeft: Int {
        Calendar.current.dateComponents([.day],
            from: .now,
            to: store.config.user.examDate).day ?? 0
    }

    var progressPercent: Double {
        let total = 285.0
        let passed = Double(285 - max(0, daysLeft))
        return min(passed / total, 1.0)
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(LinearGradient(
                    colors: [Color(hex: "#1a2e1e"), Color(hex: "#0f1f12")],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ))

            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("距离考研初试")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.7))
                    HStack(alignment: .lastTextBaseline, spacing: 4) {
                        Text("\(daysLeft)")
                            .font(.system(size: 64, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                        Text("天")
                            .font(.system(size: 22, weight: .medium))
                            .foregroundStyle(.white.opacity(0.8))
                    }
                    Text(store.config.user.examDate.formatted(.dateTime.year().month().day()))
                        .font(.system(size: 13))
                        .foregroundStyle(.white.opacity(0.5))
                }
                Spacer()
                CircularProgress(
                    progress: progressPercent,
                    color: Color(hex: "#4ade80")
                )
                .frame(width: 80, height: 80)
            }
            .padding(24)
        }
        .frame(height: 140)
    }
}

struct TodayOverviewRow: View {
    let completedCount: Int
    let studyMinutes: Int
    let streakDays: Int
    let wrongAnswersCount: Int

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                OverviewChip(
                    icon: "checkmark.circle.fill",
                    label: "今日已完成",
                    value: "\(completedCount) 项",
                    color: .green
                )
                OverviewChip(
                    icon: "clock.fill",
                    label: "学习时长",
                    value: formatMinutes(studyMinutes),
                    color: .blue
                )
                OverviewChip(
                    icon: "flame.fill",
                    label: "连续打卡",
                    value: "\(streakDays) 天",
                    color: .orange
                )
                OverviewChip(
                    icon: "exclamationmark.triangle.fill",
                    label: "错题待复习",
                    value: "\(wrongAnswersCount) 题",
                    color: .red
                )
            }
            .padding(.horizontal, 16)
        }
        .padding(.horizontal, -16)
    }

    func formatMinutes(_ minutes: Int) -> String {
        let hours = minutes / 60
        let mins = minutes % 60
        if hours > 0 {
            return "\(hours)h \(mins)m"
        } else {
            return "\(mins)m"
        }
    }
}

struct OverviewChip: View {
    let icon: String
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundStyle(color)
                Text(label)
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }
            Text(value)
                .font(.system(size: 18, weight: .semibold, design: .rounded))
                .foregroundStyle(.primary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
}

struct TodayTodoCard: View {
    let todos: [Todo]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("今日待办")
                    .font(.headline)
                Spacer()
                NavigationLink(destination: iOSTodoView()) {
                    Text("查看全部")
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                }
            }

            if todos.isEmpty {
                Text("暂无待办事项")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, 20)
            } else {
                VStack(spacing: 8) {
                    ForEach(todos) { todo in
                        HStack(spacing: 10) {
                            Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(todo.isCompleted ? .green : .secondary)
                            Text(todo.title)
                                .font(.system(size: 14))
                                .strikethrough(todo.isCompleted)
                            Spacer()
                            if let date = todo.dueDate {
                                Text(date.formatted(.dateTime.month().day()))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
}

struct QuickCheckInCard: View {
    var body: some View {
        NavigationLink(destination: iOSDailyLogView()) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("每日打卡")
                        .font(.headline)
                    Text("记录今天的学习情况")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "calendar.badge.checkmark")
                    .font(.title2)
                    .foregroundStyle(.blue)
            }
            .padding(16)
            .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        }
        .buttonStyle(.plain)
    }
}

struct SubjectProgressCard: View {
    let notes: [Note]
    let wrongAnswers: [WrongAnswer]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("各科进度")
                .font(.headline)

            VStack(spacing: 10) {
                SubjectProgressRow(
                    subject: "数学",
                    icon: "function",
                    color: .orange,
                    notesCount: notes.filter { $0.subject == "math" }.count,
                    wrongCount: wrongAnswers.filter { $0.subject == "数学" }.count
                )
                SubjectProgressRow(
                    subject: "英语",
                    icon: "book.fill",
                    color: .blue,
                    notesCount: notes.filter { $0.subject == "english" }.count,
                    wrongCount: wrongAnswers.filter { $0.subject == "英语" }.count
                )
                SubjectProgressRow(
                    subject: "408",
                    icon: "cpu.fill",
                    color: .green,
                    notesCount: notes.filter { $0.subject == "cs408" }.count,
                    wrongCount: wrongAnswers.filter { $0.subject == "408" }.count
                )
                SubjectProgressRow(
                    subject: "政治",
                    icon: "flag.fill",
                    color: .red,
                    notesCount: notes.filter { $0.subject == "politics" }.count,
                    wrongCount: wrongAnswers.filter { $0.subject == "政治" }.count
                )
            }
        }
        .padding(16)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
}

struct SubjectProgressRow: View {
    let subject: String
    let icon: String
    let color: Color
    let notesCount: Int
    let wrongCount: Int

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundStyle(color)
                .frame(width: 28, height: 28)
                .background(color.opacity(0.15), in: RoundedRectangle(cornerRadius: 6))

            Text(subject)
                .font(.system(size: 15, weight: .medium))

            Spacer()

            HStack(spacing: 12) {
                Label("\(notesCount)", systemImage: "note.text")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Label("\(wrongCount)", systemImage: "exclamationmark.triangle")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct MotivationCard: View {
    let quotes = [
        "每一次努力，都是成功的铺垫",
        "坚持下去，你会感谢现在拼命的自己",
        "不要停下脚步，梦想就在前方",
        "今天的汗水，是明天的收获",
        "相信自己，你可以做到"
    ]

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "quote.bubble.fill")
                .font(.title2)
                .foregroundStyle(.blue)
            Text(quotes.randomElement() ?? quotes[0])
                .font(.system(size: 16, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal, 20)
        .background(
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 12)
        )
    }
}

#Preview {
    HomeTab()
        .modelContainer(sharedModelContainer)
        .environment(AppConfigStore.shared)
}
