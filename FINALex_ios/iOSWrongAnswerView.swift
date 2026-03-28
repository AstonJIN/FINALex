//
//  iOSWrongAnswerView.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct iOSWrongAnswerView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \WrongAnswer.createdAt, order: .reverse) private var wrongAnswers: [WrongAnswer]
    @State private var searchText = ""
    @State private var selectedSubject = "全部"
    @State private var showResolvedOnly = false
    @State private var showingAddSheet = false

    var filteredWrongAnswers: [WrongAnswer] {
        var result = wrongAnswers

        if selectedSubject != "全部" {
            result = result.filter { $0.subject == selectedSubject }
        }

        if showResolvedOnly {
            result = result.filter { $0.isResolved }
        }

        if !searchText.isEmpty {
            result = result.filter { $0.questionText.localizedCaseInsensitiveContains(searchText) }
        }

        return result
    }

    var stats: (total: Int, pending: Int, resolved: Int) {
        let total = wrongAnswers.count
        let resolved = wrongAnswers.filter { $0.isResolved }.count
        let pending = total - resolved
        return (total, pending, resolved)
    }

    var body: some View {
        VStack(spacing: 0) {
            // 统计卡片
            HStack(spacing: 16) {
                StatBadge(label: "总计", value: "\(stats.total)", color: .blue)
                StatBadge(label: "待复习", value: "\(stats.pending)", color: .orange)
                StatBadge(label: "已掌握", value: "\(stats.resolved)", color: .green)
            }
            .padding()
            .background(Color(.systemGroupedBackground))

            List {
                ForEach(filteredWrongAnswers) { wrongAnswer in
                    NavigationLink(destination: iOSWrongAnswerDetailView(wrongAnswer: wrongAnswer)) {
                        WrongAnswerRow(wrongAnswer: wrongAnswer)
                    }
                }
                .onDelete(perform: deleteWrongAnswers)
            }
        }
        .searchable(text: $searchText, prompt: "搜索错题")
        .navigationTitle("错题本")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Menu {
                    Button(action: { selectedSubject = "全部" }) {
                        Label("全部", systemImage: selectedSubject == "全部" ? "checkmark" : "")
                    }
                    Button(action: { selectedSubject = "数学" }) {
                        Label("数学", systemImage: selectedSubject == "数学" ? "checkmark" : "")
                    }
                    Button(action: { selectedSubject = "英语" }) {
                        Label("英语", systemImage: selectedSubject == "英语" ? "checkmark" : "")
                    }
                    Button(action: { selectedSubject = "408" }) {
                        Label("408", systemImage: selectedSubject == "408" ? "checkmark" : "")
                    }
                    Button(action: { selectedSubject = "政治" }) {
                        Label("政治", systemImage: selectedSubject == "政治" ? "checkmark" : "")
                    }
                    Divider()
                    Toggle("仅显示已掌握", isOn: $showResolvedOnly)
                } label: {
                    Label(selectedSubject, systemImage: "line.3.horizontal.decrease.circle")
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            iOSAddWrongAnswerSheet()
        }
    }

    func deleteWrongAnswers(at offsets: IndexSet) {
        for index in offsets {
            context.delete(filteredWrongAnswers[index])
        }
    }
}

struct StatBadge: View {
    let label: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundStyle(color)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 10))
    }
}

struct WrongAnswerRow: View {
    let wrongAnswer: WrongAnswer

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(wrongAnswer.subject)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(subjectColor.opacity(0.15), in: Capsule())
                    .foregroundStyle(subjectColor)

                if !wrongAnswer.chapter.isEmpty {
                    Text(wrongAnswer.chapter)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                ReasonBadge(reason: wrongAnswer.reason)
            }

            Text(wrongAnswer.questionText)
                .font(.system(size: 14))
                .lineLimit(2)

            HStack {
                Label("复习 \(wrongAnswer.reviewCount) 次", systemImage: "arrow.clockwise")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Spacer()

                if wrongAnswer.isResolved {
                    Label("已掌握", systemImage: "checkmark.circle.fill")
                        .font(.caption)
                        .foregroundStyle(.green)
                }
            }
        }
        .padding(.vertical, 4)
    }

    var subjectColor: Color {
        switch wrongAnswer.subject {
        case "数学": return .orange
        case "英语": return .blue
        case "408": return .green
        case "政治": return .red
        default: return .gray
        }
    }
}

struct ReasonBadge: View {
    let reason: WrongAnswerReason

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: iconName)
                .font(.system(size: 10))
            Text(displayName)
                .font(.caption2)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(color.opacity(0.15), in: Capsule())
        .foregroundStyle(color)
    }

    var displayName: String {
        switch reason {
        case .conceptUnclear: return "概念不清"
        case .careless: return "粗心大意"
        case .neverSeen: return "没见过"
        case .methodWrong: return "方法错误"
        }
    }

    var iconName: String {
        switch reason {
        case .conceptUnclear: return "book.closed"
        case .careless: return "exclamationmark.triangle"
        case .neverSeen: return "questionmark.circle"
        case .methodWrong: return "xmark.circle"
        }
    }

    var color: Color {
        switch reason {
        case .conceptUnclear: return .blue
        case .careless: return .orange
        case .neverSeen: return .purple
        case .methodWrong: return .red
        }
    }
}

struct iOSAddWrongAnswerSheet: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var subject = "数学"
    @State private var chapter = ""
    @State private var questionText = ""
    @State private var myAnswer = ""
    @State private var correctAnswer = ""
    @State private var analysis = ""
    @State private var reason: WrongAnswerReason = .conceptUnclear

    var body: some View {
        NavigationStack {
            Form {
                Section("科目") {
                    Picker("科目", selection: $subject) {
                        Text("数学").tag("数学")
                        Text("英语").tag("英语")
                        Text("408").tag("408")
                        Text("政治").tag("政治")
                    }
                    .pickerStyle(.segmented)

                    TextField("章节", text: $chapter)
                }

                Section("题目") {
                    TextEditor(text: $questionText)
                        .frame(height: 100)
                }

                Section("我的答案") {
                    TextEditor(text: $myAnswer)
                        .frame(height: 60)
                }

                Section("正确答案") {
                    TextEditor(text: $correctAnswer)
                        .frame(height: 60)
                }

                Section("错误原因") {
                    Picker("原因", selection: $reason) {
                        Text("概念不清").tag(WrongAnswerReason.conceptUnclear)
                        Text("粗心大意").tag(WrongAnswerReason.careless)
                        Text("没见过").tag(WrongAnswerReason.neverSeen)
                        Text("方法错误").tag(WrongAnswerReason.methodWrong)
                    }
                    .pickerStyle(.segmented)
                }

                Section("解析") {
                    TextEditor(text: $analysis)
                        .frame(height: 100)
                }
            }
            .navigationTitle("添加错题")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("添加") {
                        let wrongAnswer = WrongAnswer(
                            subject: subject,
                            chapter: chapter,
                            questionText: questionText,
                            correctAnswer: correctAnswer,
                            myAnswer: myAnswer,
                            reason: reason,
                            analysis: analysis
                        )
                        context.insert(wrongAnswer)
                        dismiss()
                    }
                    .disabled(questionText.isEmpty)
                }
            }
        }
    }
}

struct iOSWrongAnswerDetailView: View {
    @Bindable var wrongAnswer: WrongAnswer
    @Environment(\.modelContext) private var context

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 科目和章节
                HStack {
                    Text(wrongAnswer.subject)
                        .font(.headline)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(subjectColor.opacity(0.15), in: Capsule())
                        .foregroundStyle(subjectColor)

                    if !wrongAnswer.chapter.isEmpty {
                        Text(wrongAnswer.chapter)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    ReasonBadge(reason: wrongAnswer.reason)
                }

                // 题目
                VStack(alignment: .leading, spacing: 8) {
                    Text("题目")
                        .font(.headline)
                    Text(wrongAnswer.questionText)
                        .font(.body)
                }
                .padding()
                .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 10))

                // 我的答案
                if !wrongAnswer.myAnswer.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("我的答案")
                            .font(.headline)
                        Text(wrongAnswer.myAnswer)
                            .font(.body)
                            .foregroundStyle(.red)
                    }
                    .padding()
                    .background(Color.red.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))
                }

                // 正确答案
                VStack(alignment: .leading, spacing: 8) {
                    Text("正确答案")
                        .font(.headline)
                    Text(wrongAnswer.correctAnswer)
                        .font(.body)
                        .foregroundStyle(.green)
                }
                .padding()
                .background(Color.green.opacity(0.05), in: RoundedRectangle(cornerRadius: 10))

                // 解析
                if !wrongAnswer.analysis.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("解析")
                            .font(.headline)
                        Text(wrongAnswer.analysis)
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 10))
                }

                // 复习记录
                VStack(alignment: .leading, spacing: 8) {
                    Text("复习记录")
                        .font(.headline)
                    HStack {
                        Label("复习次数", systemImage: "arrow.clockwise")
                        Spacer()
                        Text("\(wrongAnswer.reviewCount) 次")
                            .foregroundStyle(.secondary)
                    }
                    if let lastReview = wrongAnswer.lastReviewDate {
                        HStack {
                            Label("最后复习", systemImage: "clock")
                            Spacer()
                            Text(lastReview.formatted(.dateTime.month().day().hour().minute()))
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 10))

                // 操作按钮
                VStack(spacing: 12) {
                    Button {
                        wrongAnswer.reviewCount += 1
                        wrongAnswer.lastReviewDate = Date()
                        try? context.save()
                    } label: {
                        Label("标记为已复习", systemImage: "checkmark.circle")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue, in: RoundedRectangle(cornerRadius: 10))
                            .foregroundStyle(.white)
                    }

                    Button {
                        wrongAnswer.isResolved.toggle()
                        try? context.save()
                    } label: {
                        Label(wrongAnswer.isResolved ? "标记为未掌握" : "标记为已掌握",
                              systemImage: wrongAnswer.isResolved ? "xmark.circle" : "checkmark.circle.fill")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(wrongAnswer.isResolved ? Color.orange : Color.green,
                                      in: RoundedRectangle(cornerRadius: 10))
                            .foregroundStyle(.white)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("错题详情")
        .navigationBarTitleDisplayMode(.inline)
    }

    var subjectColor: Color {
        switch wrongAnswer.subject {
        case "数学": return .orange
        case "英语": return .blue
        case "408": return .green
        case "政治": return .red
        default: return .gray
        }
    }
}

#Preview {
    NavigationStack {
        iOSWrongAnswerView()
            .modelContainer(sharedModelContainer)
    }
}
