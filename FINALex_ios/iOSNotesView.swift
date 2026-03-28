//
//  iOSNotesView.swift
//  FINALex iOS
//
//  Created on 2026-03-11.
//

import SwiftUI
import SwiftData

struct iOSNotesView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Note.updatedAt, order: .reverse) private var notes: [Note]
    @State private var searchText = ""
    @State private var selectedSubject = "全部"

    var filteredNotes: [Note] {
        var result = notes

        if !searchText.isEmpty {
            result = result.filter { note in
                note.title.localizedCaseInsensitiveContains(searchText) ||
                note.plainText.localizedCaseInsensitiveContains(searchText)
            }
        }

        if selectedSubject != "全部" {
            result = result.filter { $0.subject == subjectKey(selectedSubject) }
        }

        return result
    }

    var body: some View {
        List {
            ForEach(filteredNotes) { note in
                NavigationLink(destination: iOSNoteEditorView(note: note)) {
                    NoteListRow(note: note)
                }
            }
            .onDelete(perform: deleteNotes)
        }
        .searchable(text: $searchText, prompt: "搜索笔记")
        .navigationTitle("笔记本")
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
                } label: {
                    Label(selectedSubject, systemImage: "line.3.horizontal.decrease.circle")
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    let note = Note(subject: "cs408", title: "新笔记")
                    context.insert(note)
                } label: {
                    Image(systemName: "square.and.pencil")
                }
            }
        }
    }

    func deleteNotes(at offsets: IndexSet) {
        for index in offsets {
            context.delete(filteredNotes[index])
        }
    }

    func subjectKey(_ displayName: String) -> String {
        switch displayName {
        case "数学": return "math"
        case "英语": return "english"
        case "408": return "cs408"
        case "政治": return "politics"
        default: return ""
        }
    }
}

struct NoteListRow: View {
    let note: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Circle()
                    .fill(subjectColor)
                    .frame(width: 8, height: 8)
                Text(note.title.isEmpty ? "无标题" : note.title)
                    .font(.system(size: 16, weight: .medium))
                    .lineLimit(1)
                Spacer()
                if note.isStarred {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundStyle(.yellow)
                }
            }

            Text(note.plainText.isEmpty ? "无内容" : note.plainText)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            HStack {
                Text(subjectName)
                    .font(.caption2)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(subjectColor.opacity(0.15), in: Capsule())
                    .foregroundStyle(subjectColor)

                Spacer()

                Text(note.updatedAt.formatted(.relative(presentation: .named)))
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }

    var subjectName: String {
        switch note.subject {
        case "math": return "数学"
        case "english": return "英语"
        case "cs408": return "408"
        case "politics": return "政治"
        default: return "其他"
        }
    }

    var subjectColor: Color {
        switch note.subject {
        case "math": return .orange
        case "english": return .blue
        case "cs408": return .green
        case "politics": return .red
        default: return .gray
        }
    }
}

struct iOSNoteEditorView: View {
    @Bindable var note: Note
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @FocusState private var focused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // 科目选择
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    SubjectChip(label: "数学", isSelected: note.subject == "math") {
                        note.subject = "math"
                    }
                    SubjectChip(label: "英语", isSelected: note.subject == "english") {
                        note.subject = "english"
                    }
                    SubjectChip(label: "408", isSelected: note.subject == "cs408") {
                        note.subject = "cs408"
                    }
                    SubjectChip(label: "政治", isSelected: note.subject == "politics") {
                        note.subject = "politics"
                    }
                    SubjectChip(label: "其他", isSelected: note.subject == "other") {
                        note.subject = "other"
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
            }
            Divider()

            // 标题
            TextField("笔记标题", text: $note.title)
                .font(.title2.bold())
                .padding(.horizontal, 20)
                .padding(.vertical, 14)

            Divider()

            // 正文
            iOSTextEditor(text: $note.plainText)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.horizontal, 16)
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle(note.title.isEmpty ? "新笔记" : note.title)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    note.updatedAt = Date()
                    try? context.save()
                    focused = false
                } label: {
                    Text("完成")
                        .fontWeight(.semibold)
                }
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    note.isStarred.toggle()
                } label: {
                    Image(systemName: note.isStarred ? "star.fill" : "star")
                        .foregroundStyle(note.isStarred ? .yellow : .secondary)
                }
            }
        }
    }
}

struct SubjectChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
                .background(
                    isSelected ? Color.accentColor : Color(.systemGray5),
                    in: Capsule()
                )
                .foregroundStyle(isSelected ? .white : .primary)
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }
}

struct iOSTextEditor: UIViewRepresentable {
    @Binding var text: String

    func makeUIView(context: Context) -> UITextView {
        let tv = UITextView()
        tv.font = .systemFont(ofSize: 16)
        tv.delegate = context.coordinator
        tv.backgroundColor = .clear
        tv.textContainerInset = UIEdgeInsets(top: 8, left: 4, bottom: 8, right: 4)
        return tv
    }

    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.text != text {
            uiView.text = text
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, UITextViewDelegate {
        var parent: iOSTextEditor

        init(_ parent: iOSTextEditor) {
            self.parent = parent
        }

        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.text
        }
    }
}

#Preview {
    NavigationStack {
        iOSNotesView()
            .modelContainer(sharedModelContainer)
    }
}
