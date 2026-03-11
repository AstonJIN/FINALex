//
//  DailyCheckInView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct DailyCheckInView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \DailyLog.date, order: .reverse) private var logs: [DailyLog]
    @State private var selectedDate = Date()
    @State private var showingAddLog = false

    var todayLog: DailyLog? {
        let today = Calendar.current.startOfDay(for: Date())
        return logs.first { Calendar.current.isDate($0.date, inSameDayAs: today) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                // 页面标题
                VStack(alignment: .leading, spacing: 6) {
                    Text("每日打卡")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.primary)
                    Text("记录每天的学习进度")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                }

                // 今日打卡卡片
                todayCheckInCard

                // 本周统计
                weeklyStatsSection

                // 历史记录
                historySection
            }
            .padding(36)
        }
        .sheet(isPresented: $showingAddLog) {
            AddDailyLogSheet()
        }
    }

    var todayCheckInCard: some View {
        VStack(spacing: 20) {
            if let log = todayLog {
                // 已打卡
                VStack(spacing: 16) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(.green)
                        VStack(alignment: .leading, spacing: 4) {
                            Text("今日已打卡")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundStyle(.primary)
                            Text("继续保持")
                                .font(.system(size: 13))
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                    }

                    HStack(spacing: 20) {
                        StatItem(icon: "clock.fill", value: "\(log.studyMinutes)", unit: "分钟", color: .blue)
                        StatItem(icon: "checkmark.circle.fill", value: "\(log.completedTasks)", unit: "任务", color: .green)
                        StatItem(icon: moodIcon(log.mood), value: moodText(log.mood), unit: "", color: moodColor(log.mood))
                    }

                    if !log.note.isEmpty {
                        Text(log.note)
                            .font(.system(size: 13))
                            .foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(.secondary.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
                    }
                }
            } else {
                // 未打卡
                VStack(spacing: 16) {
                    Image(systemName: "calendar.badge.clock")
                        .font(.system(size: 50))
                        .foregroundStyle(.orange)

                    Text("今天还没有打卡")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.primary)

                    Button(action: { showingAddLog = true }) {
                        Label("立即打卡", systemImage: "plus.circle.fill")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
    }

    var weeklyStatsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("本周统计")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.secondary)
                .tracking(1.5)
                .textCase(.uppercase)

            let weekLogs = getWeekLogs()
            HStack(spacing: 12) {
                WeekStatCard(
                    title: "打卡天数",
                    value: "\(weekLogs.count)",
                    icon: "calendar.badge.checkmark",
                    color: .blue
                )
                WeekStatCard(
                    title: "学习时长",
                    value: "\(weekLogs.reduce(0) { $0 + $1.studyMinutes })",
                    icon: "clock.fill",
                    color: .green
                )
                WeekStatCard(
                    title: "完成任务",
                    value: "\(weekLogs.reduce(0) { $0 + $1.completedTasks })",
                    icon: "checkmark.circle.fill",
                    color: .purple
                )
            }
        }
    }

    var historySection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("历史记录")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.secondary)
                .tracking(1.5)
                .textCase(.uppercase)

            if logs.isEmpty {
                Text("暂无打卡记录")
                    .foregroundStyle(.secondary)
                    .padding(.vertical, 20)
            } else {
                VStack(spacing: 12) {
                    ForEach(logs.prefix(10)) { log in
                        HistoryLogCard(log: log)
                    }
                }
            }
        }
    }

    func getWeekLogs() -> [DailyLog] {
        let calendar = Calendar.current
        let today = Date()
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: today)!
        return logs.filter { $0.date >= weekAgo }
    }

    func moodIcon(_ mood: String) -> String {
        switch mood {
        case "great": return "face.smiling.fill"
        case "good": return "face.smiling"
        case "normal": return "minus.circle"
        case "bad": return "face.dashed"
        default: return "minus.circle"
        }
    }

    func moodText(_ mood: String) -> String {
        switch mood {
        case "great": return "很棒"
        case "good": return "不错"
        case "normal": return "一般"
        case "bad": return "不好"
        default: return "一般"
        }
    }

    func moodColor(_ mood: String) -> Color {
        switch mood {
        case "great": return .green
        case "good": return .blue
        case "normal": return .orange
        case "bad": return .red
        default: return .gray
        }
    }
}

struct StatItem: View {
    let icon: String
    let value: String
    let unit: String
    let color: Color

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundStyle(color)
            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(.system(size: 18, weight: .bold, design: .monospaced))
                    .foregroundStyle(.primary)
                if !unit.isEmpty {
                    Text(unit)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.secondary.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
    }
}

struct WeekStatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundStyle(color)

            Text(value)
                .font(.system(size: 24, weight: .bold, design: .monospaced))
                .foregroundStyle(.primary)

            Text(title)
                .font(.system(size: 12))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
    }
}

struct HistoryLogCard: View {
    let log: DailyLog

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(log.date, style: .date)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.primary)
                Text(log.date, style: .relative)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            HStack(spacing: 16) {
                Label("\(log.studyMinutes)分钟", systemImage: "clock.fill")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Label("\(log.completedTasks)任务", systemImage: "checkmark.circle.fill")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
    }
}

struct AddDailyLogSheet: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var studyMinutes = 0
    @State private var completedTasks = 0
    @State private var mood = "normal"
    @State private var note = ""
    @State private var selectedSubjects: Set<String> = []
    @FocusState private var isNoteFocused: Bool

    let moods = [
        ("great", "很棒", "face.smiling.fill", Color.green),
        ("good", "不错", "face.smiling", Color.blue),
        ("normal", "一般", "minus.circle", Color.orange),
        ("bad", "不好", "face.dashed", Color.red)
    ]

    let subjects = [
        ("数学", "function", Color(red: 1.0, green: 0.84, blue: 0.0)),
        ("英语", "book", Color.blue),
        ("408", "cpu", Color.red),
        ("政治", "flag", Color.green)
    ]

    var body: some View {
        VStack(spacing: 0) {
            // 顶部标题栏
            HStack {
                Text("今日打卡")
                    .font(.system(size: 15, weight: .semibold))

                Spacer()

                Button(action: { dismiss() }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))

            Divider()

            // 主内容区
            ScrollView {
                VStack(spacing: 0) {
                    // 学习时长
                    VStack(spacing: 0) {
                        HStack {
                            Image(systemName: "clock")
                                .font(.system(size: 16))
                                .foregroundStyle(.blue)
                                .frame(width: 24)

                            Text("学习时长")
                                .font(.system(size: 13))

                            Spacer()

                            HStack(spacing: 8) {
                                Button(action: { if studyMinutes >= 30 { studyMinutes -= 30 } }) {
                                    Image(systemName: "minus.circle.fill")
                                        .font(.system(size: 20))
                                        .foregroundStyle(.secondary)
                                }
                                .buttonStyle(.plain)

                                Text("\(studyMinutes)")
                                    .font(.system(size: 18, weight: .semibold, design: .monospaced))
                                    .frame(minWidth: 50)

                                Text("分钟")
                                    .font(.system(size: 13))
                                    .foregroundStyle(.secondary)

                                Button(action: { studyMinutes += 30 }) {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.system(size: 20))
                                        .foregroundStyle(.blue)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)

                        Divider().padding(.leading, 64)
                    }

                    // 完成任务数
                    VStack(spacing: 0) {
                        HStack {
                            Image(systemName: "checkmark.circle")
                                .font(.system(size: 16))
                                .foregroundStyle(.green)
                                .frame(width: 24)

                            Text("完成任务")
                                .font(.system(size: 13))

                            Spacer()

                            HStack(spacing: 8) {
                                Button(action: { if completedTasks > 0 { completedTasks -= 1 } }) {
                                    Image(systemName: "minus.circle.fill")
                                        .font(.system(size: 20))
                                        .foregroundStyle(.secondary)
                                }
                                .buttonStyle(.plain)

                                Text("\(completedTasks)")
                                    .font(.system(size: 18, weight: .semibold, design: .monospaced))
                                    .frame(minWidth: 50)

                                Text("个")
                                    .font(.system(size: 13))
                                    .foregroundStyle(.secondary)

                                Button(action: { completedTasks += 1 }) {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.system(size: 20))
                                        .foregroundStyle(.green)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)

                        Divider().padding(.leading, 64)
                    }

                    // 今日心情
                    VStack(spacing: 0) {
                        HStack(alignment: .top) {
                            Image(systemName: "face.smiling")
                                .font(.system(size: 16))
                                .foregroundStyle(.purple)
                                .frame(width: 24)

                            Text("今日心情")
                                .font(.system(size: 13))

                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 12)
                        .padding(.bottom, 8)

                        HStack(spacing: 8) {
                            ForEach(moods, id: \.0) { moodValue, label, icon, color in
                                Button(action: { mood = moodValue }) {
                                    VStack(spacing: 6) {
                                        Image(systemName: icon)
                                            .font(.system(size: 24))
                                            .foregroundStyle(mood == moodValue ? color : .secondary)

                                        Text(label)
                                            .font(.system(size: 11))
                                            .foregroundStyle(mood == moodValue ? color : .secondary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8)
                                            .fill(mood == moodValue ? color.opacity(0.1) : Color.clear)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(mood == moodValue ? color.opacity(0.3) : Color.clear, lineWidth: 1.5)
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 64)
                        .padding(.bottom, 12)

                        Divider().padding(.leading, 64)
                    }

                    // 学习科目
                    VStack(spacing: 0) {
                        HStack(alignment: .top) {
                            Image(systemName: "book")
                                .font(.system(size: 16))
                                .foregroundStyle(.orange)
                                .frame(width: 24)

                            Text("学习科目")
                                .font(.system(size: 13))

                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 12)
                        .padding(.bottom, 8)

                        HStack(spacing: 8) {
                            ForEach(subjects, id: \.0) { name, icon, color in
                                Button(action: {
                                    if selectedSubjects.contains(name) {
                                        selectedSubjects.remove(name)
                                    } else {
                                        selectedSubjects.insert(name)
                                    }
                                }) {
                                    HStack(spacing: 6) {
                                        Image(systemName: icon)
                                            .font(.system(size: 14))
                                        Text(name)
                                            .font(.system(size: 12, weight: .medium))
                                    }
                                    .foregroundStyle(selectedSubjects.contains(name) ? .white : color)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(
                                        Capsule()
                                            .fill(selectedSubjects.contains(name) ? color : color.opacity(0.1))
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 64)
                        .padding(.bottom, 12)

                        Divider().padding(.leading, 64)
                    }

                    // 备注
                    VStack(spacing: 0) {
                        HStack(alignment: .top) {
                            Image(systemName: "note.text")
                                .font(.system(size: 16))
                                .foregroundStyle(.secondary)
                                .frame(width: 24)

                            VStack(alignment: .leading, spacing: 8) {
                                Text("备注")
                                    .font(.system(size: 13))
                                    .foregroundStyle(.primary)

                                TextEditor(text: $note)
                                    .font(.system(size: 13))
                                    .frame(minHeight: 80, maxHeight: 120)
                                    .scrollContentBackground(.hidden)
                                    .background(Color(nsColor: .textBackgroundColor))
                                    .cornerRadius(6)
                                    .focused($isNoteFocused)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                    }
                }
            }

            Divider()

            // 底部按钮
            HStack(spacing: 12) {
                Button("取消") {
                    dismiss()
                }
                .keyboardShortcut(.cancelAction)

                Spacer()

                Button("保存打卡") {
                    let log = DailyLog(
                        studyMinutes: studyMinutes,
                        completedTasks: completedTasks,
                        mood: mood,
                        note: note,
                        subjects: Array(selectedSubjects)
                    )
                    modelContext.insert(log)
                    try? modelContext.save()
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .keyboardShortcut(.defaultAction)
            }
            .padding(20)
            .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))
        }
        .frame(width: 520, height: 600)
        .background(Color(nsColor: .windowBackgroundColor))
    }
}

#Preview {
    DailyCheckInView()
        .modelContainer(for: DailyLog.self, inMemory: true)
}
