//
//  PoliticsView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct PoliticsView: View {
    @Query(filter: #Predicate<Note> { $0.subject == "政治" })
    private var politicsNotes: [Note]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("思想政治理论")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)

                // 考试内容
                VStack(alignment: .leading, spacing: 12) {
                    Text("考试内容")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        PoliticsCard(
                            title: "马克思主义基本原理（马原）",
                            score: "22分",
                            description: "马克思主义哲学、政治经济学",
                            color: .red
                        )

                        PoliticsCard(
                            title: "毛泽东思想和中国特色社会主义理论体系概论（毛中特）",
                            score: "28分",
                            description: "毛泽东思想、邓小平理论、三个代表、科学发展观、习近平新时代中国特色社会主义思想",
                            color: .orange
                        )

                        PoliticsCard(
                            title: "中国近现代史纲要（史纲）",
                            score: "14分",
                            description: "1840年以来的中国历史",
                            color: .blue
                        )

                        PoliticsCard(
                            title: "思想道德与法治（思修）",
                            score: "16分",
                            description: "思想道德修养、法律基础",
                            color: .green
                        )

                        PoliticsCard(
                            title: "形势与政策（形策）",
                            score: "10分",
                            description: "时事政治",
                            color: .purple
                        )

                        PoliticsCard(
                            title: "当代世界经济与政治",
                            score: "10分",
                            description: "国际关系",
                            color: .purple
                        )
                    }
                    .padding(.horizontal)
                }

                Divider()

                // 备考建议
                VStack(alignment: .leading, spacing: 12) {
                    Text("备考时间节点")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("• 9月前：不需要开始，专注数学+408+英语")
                        Text("• 9月：开始看肖秀荣精讲精练 + 刷1000题")
                        Text("• 11月：背诵大题框架，腿姐背诵手册")
                        Text("• 12月：背肖四大题（每年必压中2-3题）")
                        Text("• 推荐书目：肖秀荣《精讲精练》《1000题》《肖四》《肖八》")
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }

                Divider()

                // 笔记列表
                VStack(alignment: .leading, spacing: 12) {
                    Text("我的笔记 (\(politicsNotes.count))")
                        .font(.headline)
                        .padding(.horizontal)

                    if politicsNotes.isEmpty {
                        Text("暂无政治笔记")
                            .foregroundColor(.secondary)
                            .padding()
                    } else {
                        ForEach(politicsNotes) { note in
                            NoteCard(note: note)
                        }
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("思想政治理论")
    }
}

struct PoliticsCard: View {
    let title: String
    let score: String
    let description: String
    let color: Color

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
                    .foregroundColor(color)
            }

            Text(description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    PoliticsView()
        .modelContainer(for: Note.self, inMemory: true)
}
