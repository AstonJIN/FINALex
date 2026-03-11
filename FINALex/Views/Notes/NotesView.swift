//
//  NotesView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import SwiftData
import AppKit

struct NotesView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Note.updatedAt, order: .reverse) private var notes: [Note]

    @State private var searchText = ""
    @State private var selectedSubject = "all"
    @State private var showingStarred = false

    let subjects = [
        ("all",      "全部",  Color.primary),
        ("math",     "数学",  Color(red: 1.0, green: 0.84, blue: 0.0)),
        ("english",  "英语",  Color.blue),
        ("cs408",    "408",   Color.red),
        ("politics", "政治",  Color.green),
    ]

    var filteredNotes: [Note] {
        notes.filter { note in
            let subjectMatch = selectedSubject == "all" || note.subject == selectedSubject
            let starMatch = !showingStarred || note.isStarred
            let searchMatch = searchText.isEmpty
                || note.title.localizedCaseInsensitiveContains(searchText)
                || note.plainText.localizedCaseInsensitiveContains(searchText)
            return subjectMatch && starMatch && searchMatch
        }
    }

    var body: some View {
        NavigationSplitView {
            noteList
                .navigationSplitViewColumnWidth(min: 240, ideal: 280, max: 340)
        } detail: {
            // detail 列：显示空状态提示（不再嵌入编辑器）
            VStack(spacing: 16) {
                Image(systemName: "note.text")
                    .font(.system(size: 40, weight: .ultraLight))
                    .foregroundStyle(.quaternary)
                Text("选择笔记在独立窗口中编辑")
                    .font(.system(size: 14))
                    .foregroundStyle(.tertiary)
                Text("支持多窗口同时编辑多篇笔记")
                    .font(.system(size: 12))
                    .foregroundStyle(.quaternary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .ignoresSafeArea(.all)
        }
        .navigationSplitViewStyle(.balanced)
    }

    // ── 左侧笔记列表
    var noteList: some View {
        VStack(spacing: 0) {
            // 搜索框
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                    .font(.system(size: 12))
                TextField("搜索笔记…", text: $searchText)
                    .textFieldStyle(.plain)
                    .font(.system(size: 13))
                if !searchText.isEmpty {
                    Button { searchText = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                            .font(.system(size: 12))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.primary.opacity(0.06),
                        in: RoundedRectangle(cornerRadius: 8))
            .padding(.horizontal, 12)
            .padding(.top, 12)

            // 科目过滤
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(subjects, id: \.0) { key, label, color in
                        Button(label) { selectedSubject = key }
                            .font(.system(size: 11, weight: .medium))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(
                                selectedSubject == key
                                    ? color.opacity(0.15) : Color.primary.opacity(0.05),
                                in: Capsule()
                            )
                            .overlay(
                                Capsule().strokeBorder(
                                    selectedSubject == key
                                        ? color.opacity(0.35) : Color.clear,
                                    lineWidth: 0.6
                                )
                            )
                            .foregroundStyle(selectedSubject == key ? color : .secondary)
                            .buttonStyle(.plain)
                    }

                    // 星标过滤
                    Button {
                        showingStarred.toggle()
                    } label: {
                        Image(systemName: showingStarred ? "star.fill" : "star")
                            .font(.system(size: 11))
                    }
                    .padding(6)
                    .background(
                        showingStarred ? Color(red: 1.0, green: 0.84, blue: 0.0).opacity(0.15) : Color.primary.opacity(0.05),
                        in: Circle()
                    )
                    .foregroundStyle(showingStarred ? Color(red: 1.0, green: 0.84, blue: 0.0) : .secondary)
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }

            Divider()

            // 笔记列表（点击 → 打开独立窗口）
            if filteredNotes.isEmpty {
                VStack(spacing: 10) {
                    Spacer()
                    Image(systemName: searchText.isEmpty ? "note.text" : "magnifyingglass")
                        .font(.system(size: 32, weight: .ultraLight))
                        .foregroundStyle(.quaternary)
                    Text(searchText.isEmpty ? "暂无笔记" : "没有找到「\(searchText)」")
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(nsColor: .textBackgroundColor))
            } else {
                List(filteredNotes) { note in
                    NoteListRow(note: note, onDelete: { deleteNote(note) })
                        .contentShape(Rectangle())
                        .onTapGesture {
                            NoteWindowManager.shared.open(note: note, modelContext: context)
                        }
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 2, leading: 8, bottom: 2, trailing: 8))
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Color(nsColor: .textBackgroundColor))
            }

            Divider()

            // 新建按钮
            Button(action: createNote) {
                Label("新建笔记", systemImage: "square.and.pencil")
                    .font(.system(size: 13, weight: .medium))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            .foregroundStyle(.blue)
            .padding(12)
        }
        .background(Color(nsColor: .textBackgroundColor))
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: createNote) {
                    Image(systemName: "square.and.pencil")
                }
            }
        }
    }

    // ── 操作函数

    func createNote() {
        let note = Note(subject: selectedSubject == "all" ? "cs408" : selectedSubject)
        context.insert(note)
        try? context.save()
        // 新建后立刻打开编辑窗口
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            NoteWindowManager.shared.open(note: note, modelContext: context)
        }
    }

    func deleteNote(_ note: Note) {
        context.delete(note)
        try? context.save()
    }
}

// ── 列表行
struct NoteListRow: View {
    let note: Note
    let onDelete: () -> Void

    var subjectColor: Color {
        switch note.subject {
        case "math":     return Color(red: 1.0, green: 0.84, blue: 0.0)
        case "english":  return .blue
        case "cs408":    return .red
        case "politics": return .green
        default:         return .secondary
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(spacing: 6) {
                // 科目色点
                Circle()
                    .fill(subjectColor)
                    .frame(width: 7, height: 7)

                Text(note.title.isEmpty ? "无标题" : note.title)
                    .font(.system(size: 13, weight: .medium))
                    .lineLimit(1)

                Spacer()

                if note.isStarred {
                    Image(systemName: "star.fill")
                        .font(.system(size: 9))
                        .foregroundStyle(Color(red: 1.0, green: 0.84, blue: 0.0))
                }
            }

            Text(note.preview)
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .lineLimit(2)

            HStack {
                Text(note.subjectLabel)
                    .font(.system(size: 10, weight: .medium))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(subjectColor.opacity(0.12), in: Capsule())
                    .foregroundStyle(subjectColor)

                if !note.chapter.isEmpty {
                    Text(note.chapter)
                        .font(.system(size: 10))
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                }

                Spacer()

                Text(note.updatedAt.formatted(.dateTime.month(.abbreviated).day()))
                    .font(.system(size: 10))
                    .foregroundStyle(.quaternary)
            }
        }
        .padding(.vertical, 4)
        .contextMenu {
            Button("删除", role: .destructive, action: onDelete)
        }
    }
}
