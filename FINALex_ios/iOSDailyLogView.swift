//
//  iOSDailyLogView.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct iOSDailyLogView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \DailyLog.date, order: .reverse) private var dailyLogs: [DailyLog]
    @State private var showingAddSheet = false

    var todayLog: DailyLog? {
        dailyLogs.first { Calendar.current.isDateInToday($0.date) }
    }

    var weekStats: (days: Int, minutes: Int, tasks: Int) {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
        let thisWeekLogs = dailyLogs.filter { $0.date >= weekAgo }
        let days = thisWeekLogs.count
        let minutes = thisWeekLogs.reduce(0) { $0 + $1.studyMinutes }
        let tasks = thisWeekLogs.reduce(0) { $0 + $1.completedTasks }
        return (days, minutes, tasks)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 今日打卡卡片
                if let log = todayLog {
                    TodayLogCard(log: log)
                } else {
                    EmptyTodayCard(onCheckIn: { showingAddSheet = true })
                }

                // 本周统计
                WeekStatsCard(stats: weekStats)

                // 历史记录
                VStack(alignment: .leading, spacing: 12) {
                    Text("历史记录")
                        .font(.headline)
                        .padding(.horizontal)

                    ForEach(dailyLogs) { log in
                        NavigationLink(destination: iOSDailyLogDetailView(log: log)) {
                            DailyLogRow(log: log)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("每日打卡")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            iOSAddDailyLogSheet()
        }
    }
}

struct TodayLogCard: View {
    let log: DailyLog

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("今日已打卡")
                        .font(.headline)
                    Text(log.date.formatted(.dateTime.month().day()))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text(moodEmoji(log.mood))
                    .font(.system(size: 40))
            }

            HStack(spacing: 20) {
                VStack(spacing: 4) {
                    Text("\(log.studyMinutes)")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.blue)
                    Text("学习分钟")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)

                Divider()
                    .frame(height: 40)

                VStack(spacing: 4) {
                    Text("\(log.completedTasks)")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.green)
                    Text("完成任务")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
            }

            if !log.subjects.isEmpty {
                HStack {
                    ForEach(log.subjects, id: \.self) { subject in
                        Text(subject)
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.15), in: Capsule())
                            .foregroundStyle(.blue)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
        .padding(.horizontal)
    }

    func moodEmoji(_ mood: String) -> String {
        switch mood {
        case "great": return "😄"
        case "good": return "🙂"
        case "normal": return "😐"
        case "bad": return "😔"
        default: return "🙂"
        }
    }
}

struct EmptyTodayCard: View {
    let onCheckIn: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "calendar.badge.checkmark")
                .font(.system(size: 50))
                .foregroundStyle(.blue)

            Text("今日还未打卡")
                .font(.headline)

            Button(action: onCheckIn) {
                Text("立即打卡")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue, in: RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal, 40)
        }
        .padding(.vertical, 30)
        .frame(maxWidth: .infinity)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
        .padding(.horizontal)
    }
}

struct WeekStatsCard: View {
    let stats: (days: Int, minutes: Int, tasks: Int)

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("本周统计")
                .font(.headline)

            HStack(spacing: 12) {
                StatBox(label: "打卡天数", value: "\(stats.days)", unit: "天", color: .orange)
                StatBox(label: "学习时长", value: "\(stats.minutes / 60)", unit: "小时", color: .blue)
                StatBox(label: "完成任务", value: "\(stats.tasks)", unit: "个", color: .green)
            }
        }
        .padding()
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
        .padding(.horizontal)
    }
}

struct StatBox: View {
    let label: String
    let value: String
    let unit: String
    let color: Color

    var body: some View {
        VStack(spacing: 6) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
            HStack(alignment: .lastTextBaseline, spacing: 2) {
                Text(value)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(color)
                Text(unit)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(color.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
    }
}

struct DailyLogRow: View {
    let log: DailyLog

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(log.date.formatted(.dateTime.month().day().weekday(.wide)))
                    .font(.system(size: 15, weight: .medium))
                HStack(spacing: 12) {
                    Label("\(log.studyMinutes)分钟", systemImage: "clock")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Label("\(log.completedTasks)任务", systemImage: "checkmark.circle")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            Text(moodEmoji(log.mood))
                .font(.title2)
        }
        .padding()
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        .padding(.horizontal)
    }

    func moodEmoji(_ mood: String) -> String {
        switch mood {
        case "great": return "😄"
        case "good": return "🙂"
        case "normal": return "😐"
        case "bad": return "😔"
        default: return "🙂"
        }
    }
}

struct iOSAddDailyLogSheet: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var studyMinutes = 0
    @State private var completedTasks = 0
    @State private var mood = "good"
    @State private var note = ""
    @State private var selectedSubjects: Set<String> = []

    let subjects = ["数学", "英语", "408", "政治"]

    var body: some View {
        NavigationStack {
            Form {
                Section("学习数据") {
                    HStack {
                        Text("学习时长")
                        Spacer()
                        Stepper("\(studyMinutes) 分钟", value: $studyMinutes, in: 0...720, step: 15)
                    }

                    HStack {
                        Text("完成任务")
                        Spacer()
                        Stepper("\(completedTasks) 个", value: $completedTasks, in: 0...50)
                    }
                }

                Section("今日心情") {
                    Picker("心情", selection: $mood) {
                        Text("😄 很棒").tag("great")
                        Text("🙂 不错").tag("good")
                        Text("😐 一般").tag("normal")
                        Text("😔 不好").tag("bad")
                    }
                    .pickerStyle(.segmented)
                }

                Section("学习科目") {
                    ForEach(subjects, id: \.self) { subject in
                        Button {
                            if selectedSubjects.contains(subject) {
                                selectedSubjects.remove(subject)
                            } else {
                                selectedSubjects.insert(subject)
                            }
                        } label: {
                            HStack {
                                Text(subject)
                                    .foregroundStyle(.primary)
                                Spacer()
                                if selectedSubjects.contains(subject) {
                                    Image(systemName: "checkmark")
                                        .foregroundStyle(.blue)
                                }
                            }
                        }
                    }
                }

                Section("备注") {
                    TextEditor(text: $note)
                        .frame(height: 100)
                }
            }
            .navigationTitle("每日打卡")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        let log = DailyLog(
                            date: Date(),
                            studyMinutes: studyMinutes,
                            completedTasks: completedTasks,
                            mood: mood,
                            note: note,
                            subjects: Array(selectedSubjects)
                        )
                        context.insert(log)
                        dismiss()
                    }
                }
            }
        }
    }
}

struct iOSDailyLogDetailView: View {
    @Bindable var log: DailyLog
    @Environment(\.modelContext) private var context

    var body: some View {
        Form {
            Section("日期") {
                Text(log.date.formatted(.dateTime.year().month().day().weekday(.wide)))
            }

            Section("学习数据") {
                HStack {
                    Text("学习时长")
                    Spacer()
                    Stepper("\(log.studyMinutes) 分钟", value: $log.studyMinutes, in: 0...720, step: 15)
                }

                HStack {
                    Text("完成任务")
                    Spacer()
                    Stepper("\(log.completedTasks) 个", value: $log.completedTasks, in: 0...50)
                }
            }

            Section("心情") {
                Picker("心情", selection: $log.mood) {
                    Text("😄 很棒").tag("great")
                    Text("🙂 不错").tag("good")
                    Text("😐 一般").tag("normal")
                    Text("😔 不好").tag("bad")
                }
                .pickerStyle(.segmented)
            }

            Section("学习科目") {
                if log.subjects.isEmpty {
                    Text("未选择科目")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(log.subjects, id: \.self) { subject in
                        Text(subject)
                    }
                }
            }

            if !log.note.isEmpty {
                Section("备注") {
                    Text(log.note)
                }
            }
        }
        .navigationTitle("打卡详情")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("保存") {
                    try? context.save()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        iOSDailyLogView()
            .modelContainer(sharedModelContainer)
    }
}
