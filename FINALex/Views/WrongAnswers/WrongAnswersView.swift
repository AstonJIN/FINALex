//
//  WrongAnswersView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData
import UniformTypeIdentifiers

struct WrongAnswersView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \WrongAnswer.updatedAt, order: .reverse) private var wrongAnswers: [WrongAnswer]
    @State private var selectedSubject = "全部"
    @State private var showResolvedOnly = false
    @State private var showingAddWrong = false

    let subjects = ["全部", "数学", "英语", "408", "政治"]

    var filteredAnswers: [WrongAnswer] {
        wrongAnswers.filter { answer in
            let matchesSubject = selectedSubject == "全部" || answer.subject == selectedSubject
            let matchesResolved = !showResolvedOnly || answer.isResolved
            return matchesSubject && matchesResolved
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // 头部
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("错题本")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.primary)
                    Text("记录错题，反复复习")
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                // 统计
                HStack(spacing: 20) {
                    StatBadge(
                        value: wrongAnswers.count,
                        label: "总错题",
                        color: .red
                    )
                    StatBadge(
                        value: wrongAnswers.filter { !$0.isResolved }.count,
                        label: "待复习",
                        color: .orange
                    )
                    StatBadge(
                        value: wrongAnswers.filter { $0.isResolved }.count,
                        label: "已掌握",
                        color: .green
                    )
                }

                Button(action: { showingAddWrong = true }) {
                    Label("添加错题", systemImage: "plus")
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()

            Divider()

            // 工具栏
            HStack {
                Picker("科目", selection: $selectedSubject) {
                    ForEach(subjects, id: \.self) { subject in
                        Text(subject).tag(subject)
                    }
                }
                .pickerStyle(.segmented)
                .frame(maxWidth: 400)

                Spacer()

                Toggle("仅显示已掌握", isOn: $showResolvedOnly)
                    .toggleStyle(.switch)
            }
            .padding()

            Divider()

            // 错题列表
            if filteredAnswers.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle")
                        .font(.system(size: 60))
                        .foregroundStyle(.green)
                    Text(showResolvedOnly ? "暂无已掌握的错题" : "暂无错题")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(filteredAnswers) { answer in
                            WrongAnswerCard(answer: answer)
                        }
                    }
                    .padding()
                }
            }
        }
        .sheet(isPresented: $showingAddWrong) {
            AddWrongAnswerSheet()
        }
    }
}

struct StatBadge: View {
    let value: Int
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 24, weight: .bold, design: .monospaced))
                .foregroundStyle(color)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct WrongAnswerCard: View {
    @Bindable var answer: WrongAnswer
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 头部
            HStack {
                // 原因标签
                HStack(spacing: 6) {
                    Image(systemName: answer.reason.icon)
                        .font(.system(size: 11))
                    Text(answer.reason.rawValue)
                        .font(.system(size: 11, weight: .semibold))
                }
                .foregroundStyle(reasonColor(answer.reason))
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(reasonColor(answer.reason).opacity(0.15), in: Capsule())

                Text(answer.subject)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                if !answer.chapter.isEmpty {
                    Text("·")
                        .foregroundStyle(.secondary)
                    Text(answer.chapter)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                // 复习次数
                HStack(spacing: 4) {
                    Image(systemName: "arrow.clockwise")
                        .font(.caption2)
                    Text("\(answer.reviewCount)")
                        .font(.caption)
                }
                .foregroundStyle(.secondary)

                // 已掌握标记
                Button(action: { answer.isResolved.toggle() }) {
                    Image(systemName: answer.isResolved ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(answer.isResolved ? .green : .secondary)
                }
                .buttonStyle(.plain)
            }

            // 题目
            Text(answer.questionText)
                .font(.system(size: 14))
                .foregroundStyle(.primary)
                .lineLimit(isExpanded ? nil : 3)

            // 题目图片预览
            if let imageData = answer.questionImageData,
               let nsImage = NSImage(data: imageData) {
                Image(nsImage: nsImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: isExpanded ? 300 : 150)
                    .cornerRadius(8)
            }

            // 展开/收起按钮
            Button(action: { withAnimation { isExpanded.toggle() } }) {
                HStack {
                    Text(isExpanded ? "收起" : "查看详情")
                        .font(.caption)
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption2)
                }
                .foregroundStyle(.blue)
            }
            .buttonStyle(.plain)

            // 详细信息（展开时显示）
            if isExpanded {
                VStack(alignment: .leading, spacing: 12) {
                    if !answer.myAnswer.isEmpty || answer.answerImageData != nil {
                        DetailSection(
                            title: "我的答案",
                            content: answer.myAnswer,
                            imageData: answer.answerImageData,
                            color: .red
                        )
                    }

                    if !answer.correctAnswer.isEmpty {
                        DetailSection(
                            title: "正确答案",
                            content: answer.correctAnswer,
                            imageData: nil,
                            color: .green
                        )
                    }

                    if !answer.analysis.isEmpty || answer.analysisImageData != nil {
                        DetailSection(
                            title: "解析",
                            content: answer.analysis,
                            imageData: answer.analysisImageData,
                            color: .blue
                        )
                    }

                    // 复习按钮
                    Button(action: {
                        answer.reviewCount += 1
                        answer.lastReviewDate = Date()
                        answer.updatedAt = Date()
                    }) {
                        Label("标记为已复习", systemImage: "arrow.clockwise")
                            .font(.system(size: 13))
                    }
                    .buttonStyle(.bordered)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
    }

    func reasonColor(_ reason: WrongAnswerReason) -> Color {
        switch reason {
        case .conceptUnclear: return .blue
        case .careless: return .orange
        case .neverSeen: return .purple
        case .methodWrong: return .red
        }
    }
}

struct DetailSection: View {
    let title: String
    let content: String
    let imageData: Data?
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(color)

            if !content.isEmpty {
                Text(content)
                    .font(.system(size: 13))
                    .foregroundStyle(.primary)
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(color.opacity(0.05), in: RoundedRectangle(cornerRadius: 8))
            }

            if let imageData = imageData,
               let nsImage = NSImage(data: imageData) {
                Image(nsImage: nsImage)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 300)
                    .cornerRadius(8)
            }
        }
    }
}

struct AddWrongAnswerSheet: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var subject = "数学"
    @State private var chapter = ""
    @State private var questionText = ""
    @State private var myAnswer = ""
    @State private var correctAnswer = ""
    @State private var reason = WrongAnswerReason.conceptUnclear
    @State private var analysis = ""
    @State private var questionImage: NSImage?
    @State private var answerImage: NSImage?
    @State private var analysisImage: NSImage?

    let subjects = ["数学", "英语", "408", "政治"]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // 基本信息
                    GroupBox("基本信息") {
                        VStack(spacing: 12) {
                            HStack {
                                Text("科目")
                                    .frame(width: 80, alignment: .leading)
                                Picker("", selection: $subject) {
                                    ForEach(subjects, id: \.self) { subject in
                                        Text(subject).tag(subject)
                                    }
                                }
                                .labelsHidden()
                            }

                            HStack {
                                Text("章节")
                                    .frame(width: 80, alignment: .leading)
                                TextField("选填", text: $chapter)
                                    .textFieldStyle(.roundedBorder)
                            }

                            HStack {
                                Text("错误原因")
                                    .frame(width: 80, alignment: .leading)
                                Picker("", selection: $reason) {
                                    ForEach(WrongAnswerReason.allCases, id: \.self) { reason in
                                        Label(reason.rawValue, systemImage: reason.icon).tag(reason)
                                    }
                                }
                                .labelsHidden()
                            }
                        }
                        .padding(8)
                    }

                    // 题目
                    GroupBox("题目") {
                        VStack(alignment: .leading, spacing: 8) {
                            TextEditor(text: $questionText)
                                .frame(minHeight: 100)
                                .font(.system(size: 13))

                            ImagePickerButton(
                                title: "添加题目图片",
                                image: $questionImage
                            )

                            if let image = questionImage {
                                ImagePreview(image: image) {
                                    questionImage = nil
                                }
                            }
                        }
                        .padding(8)
                    }

                    // 我的答案
                    GroupBox("我的答案") {
                        VStack(alignment: .leading, spacing: 8) {
                            TextEditor(text: $myAnswer)
                                .frame(minHeight: 80)
                                .font(.system(size: 13))

                            ImagePickerButton(
                                title: "添加答案图片",
                                image: $answerImage
                            )

                            if let image = answerImage {
                                ImagePreview(image: image) {
                                    answerImage = nil
                                }
                            }
                        }
                        .padding(8)
                    }

                    // 正确答案
                    GroupBox("正确答案") {
                        VStack(alignment: .leading, spacing: 8) {
                            TextEditor(text: $correctAnswer)
                                .frame(minHeight: 80)
                                .font(.system(size: 13))
                        }
                        .padding(8)
                    }

                    // 解析
                    GroupBox("解析") {
                        VStack(alignment: .leading, spacing: 8) {
                            TextEditor(text: $analysis)
                                .frame(minHeight: 100)
                                .font(.system(size: 13))

                            ImagePickerButton(
                                title: "添加解析图片",
                                image: $analysisImage
                            )

                            if let image = analysisImage {
                                ImagePreview(image: image) {
                                    analysisImage = nil
                                }
                            }
                        }
                        .padding(8)
                    }
                }
                .padding()
            }
            .navigationTitle("添加错题")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        let wrongAnswer = WrongAnswer(
                            subject: subject,
                            chapter: chapter,
                            questionText: questionText,
                            correctAnswer: correctAnswer,
                            myAnswer: myAnswer,
                            reason: reason,
                            analysis: analysis,
                            questionImageData: questionImage?.tiffRepresentation,
                            answerImageData: answerImage?.tiffRepresentation,
                            analysisImageData: analysisImage?.tiffRepresentation
                        )
                        modelContext.insert(wrongAnswer)
                        dismiss()
                    }
                    .disabled(questionText.isEmpty)
                }
            }
        }
        .frame(minWidth: 700, minHeight: 700)
    }
}

struct ImagePickerButton: View {
    let title: String
    @Binding var image: NSImage?

    var body: some View {
        Button(action: selectImage) {
            Label(title, systemImage: "photo")
                .font(.system(size: 12))
        }
        .buttonStyle(.bordered)
    }

    func selectImage() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.allowedContentTypes = [.image]

        if panel.runModal() == .OK, let url = panel.url {
            image = NSImage(contentsOf: url)
        }
    }
}

struct ImagePreview: View {
    let image: NSImage
    let onRemove: () -> Void

    var body: some View {
        HStack {
            Image(nsImage: image)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 200)
                .cornerRadius(8)

            Spacer()

            Button(action: onRemove) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(8)
        .background(.secondary.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    WrongAnswersView()
        .modelContainer(for: WrongAnswer.self, inMemory: true)
}
