//
//  EnglishView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct EnglishView: View {
    @Query(filter: #Predicate<Note> { $0.subject == "英语" })
    private var englishNotes: [Note]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("英语二")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)

                // 考试内容
                VStack(alignment: .leading, spacing: 12) {
                    Text("考试题型")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        ExamTypeCard(title: "完形填空", score: "10分", description: "20题 × 0.5分，叙事类文章")
                        ExamTypeCard(title: "阅读 Part A", score: "30分", description: "4篇文章，20题 × 1.5分（英一2分/题）")
                        ExamTypeCard(title: "阅读 Part B", score: "10分", description: "1篇，5题 × 2分（排序/匹配）")
                        ExamTypeCard(title: "翻译", score: "15分", description: "英译汉约150词，应用类文章")
                        ExamTypeCard(title: "小作文", score: "10分", description: "书信、通知、备忘录等应用文")
                        ExamTypeCard(title: "大作文", score: "25分", description: "图表作文（柱图/饼图/曲线图）")
                    }
                    .padding(.horizontal)
                }

                Divider()

                // 备考建议
                VStack(alignment: .leading, spacing: 12) {
                    Text("备考策略")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("• 词汇：核心5500词，坚持到考试前")
                        Text("• 阅读：英二难度低于英一，每天1-2篇真题")
                        Text("• 写作：图表作文有固定模板，需提前准备")
                        Text("• 完形：逻辑推理为主，文章读懂即可")
                        Text("⚠️ 注意：华东师范大学考英语二，不是英语一")
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }

                Divider()

                // 笔记列表
                VStack(alignment: .leading, spacing: 12) {
                    Text("我的笔记 (\(englishNotes.count))")
                        .font(.headline)
                        .padding(.horizontal)

                    if englishNotes.isEmpty {
                        Text("暂无英语笔记")
                            .foregroundColor(.secondary)
                            .padding()
                    } else {
                        ForEach(englishNotes) { note in
                            NoteCard(note: note)
                        }
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("英语二")
    }
}

struct ExamTypeCard: View {
    let title: String
    let score: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Spacer()
                Text(score)
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.green)
            }

            Text(description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.green.opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    EnglishView()
        .modelContainer(for: Note.self, inMemory: true)
}
