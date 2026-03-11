//
//  MathView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct MathView: View {
    @Environment(AppConfigStore.self) private var configStore
    @Query(filter: #Predicate<Note> { $0.subject == "math" })
    private var mathNotes: [Note]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                // 页面标题
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("数学二")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(.primary)

                        if #available(macOS 26.0, *) {
                            Text("数学")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(.blue)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .glassEffect(.regular.tint(.blue), in: .capsule)
                        }
                    }

                    Text("高等数学 + 线性代数")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                }

                // 章节列表（从 RAG 导入）
                VStack(alignment: .leading, spacing: 14) {
                    Text("章节知识点")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .tracking(1.5)
                        .textCase(.uppercase)

                    VStack(spacing: 12) {
                        ForEach(configStore.config.subjects.math.chapters) { chapter in
                            ChapterCard(chapter: chapter, color: .blue)
                        }
                    }
                }

                // 笔记列表
                VStack(alignment: .leading, spacing: 14) {
                    Text("我的笔记 (\(mathNotes.count))")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.secondary)
                        .tracking(1.5)
                        .textCase(.uppercase)

                    if mathNotes.isEmpty {
                        Text("暂无数学笔记")
                            .foregroundStyle(.secondary)
                            .padding(.vertical, 20)
                    } else {
                        VStack(spacing: 12) {
                            ForEach(mathNotes) { note in
                                NoteCard(note: note)
                            }
                        }
                    }
                }
            }
            .padding(36)
        }
    }
}

struct ChapterCard: View {
    let chapter: Chapter
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(chapter.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.primary)

                Spacer()

                HStack(spacing: 2) {
                    ForEach(0..<chapter.importance, id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .font(.system(size: 10))
                            .foregroundStyle(.orange)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                ForEach(chapter.keyPoints.prefix(5), id: \.self) { point in
                    HStack(alignment: .top, spacing: 10) {
                        Circle()
                            .fill(color)
                            .frame(width: 6, height: 6)
                            .padding(.top, 6)
                        Text(point)
                            .font(.system(size: 13))
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
    }
}

struct SectionCard: View {
    let title: String
    let topics: [String]
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(.primary)

            VStack(alignment: .leading, spacing: 8) {
                ForEach(topics, id: \.self) { topic in
                    HStack(spacing: 10) {
                        Circle()
                            .fill(color)
                            .frame(width: 6, height: 6)
                        Text(topic)
                            .font(.system(size: 13))
                            .foregroundStyle(.primary)
                    }
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(.primary.opacity(0.1), lineWidth: 0.6)
        }
    }
}

struct NoteCard: View {
    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(note.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.primary)
                Spacer()
                if note.isStarred {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.system(size: 12))
                }
            }

            Text(note.plainText)
                .font(.system(size: 13))
                .foregroundStyle(.secondary)
                .lineLimit(3)

            HStack {
                ForEach(note.tags, id: \.self) { tag in
                    Text(tag)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.secondary.opacity(0.1))
                        .cornerRadius(4)
                }
                Spacer()
                Text(note.updatedAt, style: .date)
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

#Preview {
    MathView()
        .modelContainer(for: Note.self, inMemory: true)
}
