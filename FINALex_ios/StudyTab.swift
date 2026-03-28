//
//  StudyTab.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI

struct StudyTab: View {
    var body: some View {
        NavigationStack {
            List {
                // 目标院校
                Section("目标院校") {
                    NavigationLink(destination: SchoolDetailView()) {
                        SchoolRow()
                    }
                }

                // 备考时间线
                Section("备考时间线") {
                    NavigationLink(destination: iOSTimelineView()) {
                        TimelinePreviewRow()
                    }
                }

                // 四科入口
                Section("考试科目") {
                    NavigationLink(destination: SubjectDetailView(subject: "数学二")) {
                        SubjectRow(icon: "function", name: "数学二", code: "302", color: .orange)
                    }
                    NavigationLink(destination: SubjectDetailView(subject: "英语二")) {
                        SubjectRow(icon: "book.fill", name: "英语二", code: "204", color: .blue)
                    }
                    NavigationLink(destination: SubjectDetailView(subject: "408")) {
                        SubjectRow(icon: "cpu.fill", name: "408 统考", code: "408", color: .green)
                    }
                    NavigationLink(destination: SubjectDetailView(subject: "政治")) {
                        SubjectRow(icon: "flag.fill", name: "思想政治", code: "101", color: .red)
                    }
                }

                // 本地书库
                Section("学习资料") {
                    NavigationLink(destination: iOSBookshelfView()) {
                        Label("本地书库", systemImage: "books.vertical.fill")
                    }
                }
            }
            .navigationTitle("备考")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct SchoolRow: View {
    @Environment(AppConfigStore.self) private var store

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray5))
                .frame(width: 44, height: 44)
                .overlay(
                    Text(store.config.school.shortName)
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(.secondary)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(store.config.school.name)
                    .font(.system(size: 15, weight: .medium))
                Text(store.config.school.majorName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct TimelinePreviewRow: View {
    @Environment(AppConfigStore.self) private var store

    var currentPhase: TimelinePhase? {
        store.config.timeline.first { phase in
            Date() >= phase.startDate && Date() <= phase.endDate
        }
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("当前阶段")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(currentPhase?.name ?? "未开始")
                    .font(.system(size: 15, weight: .medium))
            }
            Spacer()
            if let phase = currentPhase {
                Text(phase.color)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(phaseColor(phase.color).opacity(0.2), in: Capsule())
                    .foregroundStyle(phaseColor(phase.color))
            }
        }
    }

    func phaseColor(_ colorName: String) -> Color {
        switch colorName {
        case "蓝色": return .blue
        case "橙色": return .orange
        case "红色": return .red
        case "紫色": return .purple
        default: return .gray
        }
    }
}

struct SubjectRow: View {
    let icon: String
    let name: String
    let code: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(color)
                .frame(width: 36, height: 36)
                .background(color.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.system(size: 15, weight: .medium))
                Text("科目代码: \(code)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct SchoolDetailView: View {
    @Environment(AppConfigStore.self) private var store

    var body: some View {
        List {
            Section {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(store.config.school.name)
                            .font(.title2.bold())
                        Text(store.config.school.category)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGray5))
                        .frame(width: 56, height: 56)
                        .overlay(
                            Text(store.config.school.shortName)
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(.secondary)
                        )
                }
                .padding(.vertical, 8)
            }

            Section("基本信息") {
                InfoRow(label: "专业代码", value: store.config.school.majorCode)
                InfoRow(label: "专业名称", value: store.config.school.majorName)
                InfoRow(label: "学制", value: store.config.school.duration)
                InfoRow(label: "学费", value: store.config.school.tuition)
                InfoRow(label: "所在地", value: store.config.school.location)
            }

            Section("历年复试线") {
                ForEach(store.config.school.admissionLines) { line in
                    HStack {
                        Text(line.year)
                            .font(.system(size: 14, weight: .medium))
                            .frame(width: 50, alignment: .leading)
                        Spacer()
                        AdmissionBadge(score: line.scoreLine)
                        Text("进\(line.enterRetest)人")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text("录\(line.admitted)人")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Section("复试说明") {
                InfoRow(label: "总分", value: "\(store.config.school.retest.totalScore)分")
                InfoRow(label: "合格线", value: "\(store.config.school.retest.passLine)分")
                InfoRow(label: "初复试比", value: store.config.school.retest.initialToRetestRatio)
                ForEach(store.config.school.retest.components) { comp in
                    InfoRow(label: comp.name,
                            value: "\(Int(Double(comp.baseScore) * comp.multiplier))分")
                }
            }
        }
        .navigationTitle(store.config.school.shortName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.system(size: 15, weight: .medium))
        }
    }
}

struct AdmissionBadge: View {
    let score: Int

    var body: some View {
        Text("\(score)分")
            .font(.system(size: 13, weight: .semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(Color.blue.opacity(0.15), in: Capsule())
            .foregroundStyle(.blue)
    }
}

struct SubjectDetailView: View {
    let subject: String

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(subjectContent)
                    .font(.system(size: 15))
                    .padding()
            }
        }
        .navigationTitle(subject)
        .navigationBarTitleDisplayMode(.inline)
    }

    var subjectContent: String {
        switch subject {
        case "数学二":
            return """
            数学二考试科目包括：

            • 高等数学（约78%）
            • 线性代数（约22%）

            重点章节：
            1. 函数、极限、连续
            2. 一元函数微分学
            3. 一元函数积分学
            4. 多元函数微积分学
            5. 常微分方程
            6. 线性代数基础

            推荐教材：
            • 同济大学《高等数学》
            • 同济大学《线性代数》
            """
        case "英语二":
            return """
            英语二题型分析：

            • 完形填空（10分）
            • 阅读理解（50分）
            • 新题型（10分）
            • 翻译（15分）
            • 小作文（10分）
            • 大作文（15分）

            备考建议：
            1. 词汇量要求5500+
            2. 真题为王，反复练习
            3. 作文模板要灵活运用
            4. 阅读理解是重中之重
            """
        case "408":
            return """
            408统考包含四门课程：

            • 数据结构（45分）
            • 计算机组成原理（45分）
            • 操作系统（35分）
            • 计算机网络（25分）

            推荐书目：
            • 王道考研系列
            • 天勤考研系列

            刷题策略：
            1. 先看书打基础
            2. 配合视频课程
            3. 刷真题和模拟题
            4. 总结错题和知识点
            """
        case "政治":
            return """
            政治五科构成：

            • 马克思主义基本原理（24分）
            • 毛泽东思想和中国特色社会主义理论体系（30分）
            • 中国近现代史纲要（14分）
            • 思想道德修养与法律基础（16分）
            • 形势与政策（16分）

            复习建议：
            1. 9月开始不算晚
            2. 跟着名师走
            3. 多做选择题
            4. 大题背诵要有技巧
            """
        default:
            return "暂无详细信息"
        }
    }
}

struct iOSTimelineView: View {
    @Environment(AppConfigStore.self) private var store

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(store.config.timeline) { phase in
                    TimelinePhaseCard(phase: phase)
                }
            }
            .padding()
        }
        .navigationTitle("备考时间线")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct TimelinePhaseCard: View {
    let phase: TimelinePhase

    var isCurrent: Bool {
        Date() >= phase.startDate && Date() <= phase.endDate
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(phase.name)
                    .font(.headline)
                Spacer()
                Text(phaseColor)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(color.opacity(0.2), in: Capsule())
                    .foregroundStyle(color)
            }

            HStack {
                Text(phase.startDate.formatted(.dateTime.month().day()))
                Text("-")
                Text(phase.endDate.formatted(.dateTime.month().day()))
            }
            .font(.caption)
            .foregroundStyle(.secondary)

            Text("每日学习 \(String(format: "%.1f", phase.dailyHours)) 小时")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if !phase.tasks.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(phase.tasks) { task in
                        HStack(spacing: 8) {
                            Circle()
                                .fill(color)
                                .frame(width: 6, height: 6)
                            Text("\(task.subject): \(task.description)")
                                .font(.caption)
                        }
                    }
                }
            }

            if !phase.milestone.isEmpty {
                Text("里程碑: \(phase.milestone)")
                    .font(.caption)
                    .foregroundStyle(.blue)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isCurrent ? color.opacity(0.1) : Color(.systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isCurrent ? color : Color.clear, lineWidth: 2)
        )
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }

    var color: Color {
        switch phase.color {
        case "蓝色": return .blue
        case "橙色": return .orange
        case "红色": return .red
        case "紫色": return .purple
        default: return .gray
        }
    }

    var phaseColor: String {
        phase.color
    }
}

struct iOSBookshelfView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "books.vertical")
                .font(.system(size: 60))
                .foregroundStyle(.secondary)
            Text("本地书库")
                .font(.title2.bold())
            Text("iOS 版本暂不支持本地 PDF 管理\n请在 macOS 版本中使用此功能")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .navigationTitle("本地书库")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    StudyTab()
        .environment(AppConfigStore.shared)
}
