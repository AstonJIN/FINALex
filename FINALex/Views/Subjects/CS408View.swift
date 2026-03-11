//
//  CS408View.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI
import SwiftData

struct CS408View: View {
    @Environment(AppConfigStore.self) private var configStore
    @Query(filter: #Predicate<Note> { $0.subject == "408" })
    private var cs408Notes: [Note]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("408 统考")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)

                // 考试科目
                VStack(alignment: .leading, spacing: 12) {
                    Text("考试内容")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        SubjectCard(
                            title: "数据结构",
                            score: "45分（30%）",
                            topics: [
                                "线性表 - 顺序表、链表操作",
                                "栈与队列 - 顺序/链式实现、应用",
                                "树与二叉树 - 遍历、线索树",
                                "图 - DFS/BFS、最小生成树、最短路径",
                                "查找 - 折半/B树/B+树/散列",
                                "排序 - 8大排序算法、复杂度"
                            ],
                            color: .blue
                        )

                        SubjectCard(
                            title: "计算机组成原理",
                            score: "45分（30%）",
                            topics: [
                                "数据表示 - 原码/补码/移码、浮点数IEEE754",
                                "存储器 - Cache映射、虚拟内存、TLB",
                                "指令系统 - 指令格式、寻址方式",
                                "CPU - 数据通路、控制器、流水线",
                                "总线与I/O - 总线仲裁、中断、DMA"
                            ],
                            color: .purple
                        )

                        SubjectCard(
                            title: "操作系统",
                            score: "35分（23%）",
                            topics: [
                                "进程管理 - 状态转换、PCB、PV操作、死锁",
                                "处理器调度 - FCFS/SJF/优先级/轮转",
                                "内存管理 - 分页/分段、页面置换算法",
                                "文件系统 - 文件结构、目录、磁盘调度",
                                "I/O管理 - I/O控制方式、设备驱动"
                            ],
                            color: .orange
                        )

                        SubjectCard(
                            title: "计算机网络",
                            score: "25分（17%）",
                            topics: [
                                "体系结构 - OSI七层、TCP/IP五层",
                                "数据链路层 - 停等/GBN/SR、CSMA/CD",
                                "网络层 - IP地址/子网划分、路由算法",
                                "传输层 - TCP三次握手/四次挥手、流控",
                                "应用层 - HTTP、DNS、FTP、SMTP"
                            ],
                            color: .green
                        )
                    }
                    .padding(.horizontal)
                }

                Divider()

                // 章节知识点（从 RAG 导入）
                VStack(alignment: .leading, spacing: 12) {
                    Text("章节知识点")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(configStore.config.subjects.cs408.chapters) { chapter in
                            CS408ChapterCard(chapter: chapter)
                        }
                    }
                    .padding(.horizontal)
                }

                Divider()

                // 参考书目
                VStack(alignment: .leading, spacing: 12) {
                    Text("参考书目")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("• 数据结构：严蔚敏《数据结构》（C语言版）")
                        Text("• 计算机组成原理：唐朔飞《计算机组成原理》")
                        Text("• 操作系统：汤小丹《计算机操作系统》")
                        Text("• 计算机网络：谢希仁《计算机网络》")
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }

                Divider()

                // 笔记列表
                VStack(alignment: .leading, spacing: 12) {
                    Text("我的笔记 (\(cs408Notes.count))")
                        .font(.headline)
                        .padding(.horizontal)

                    if cs408Notes.isEmpty {
                        Text("暂无408笔记")
                            .foregroundColor(.secondary)
                            .padding()
                    } else {
                        ForEach(cs408Notes) { note in
                            NoteCard(note: note)
                        }
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("408 统考")
    }
}

struct CS408ChapterCard: View {
    let chapter: Chapter

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(chapter.title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Spacer()
                HStack(spacing: 2) {
                    ForEach(0..<chapter.importance, id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .font(.system(size: 9))
                            .foregroundStyle(.orange)
                    }
                }
            }

            ForEach(chapter.keyPoints.prefix(3), id: \.self) { point in
                HStack(alignment: .top) {
                    Image(systemName: "circle.fill")
                        .font(.system(size: 6))
                        .foregroundColor(.blue)
                        .padding(.top, 6)
                    Text(point)
                        .font(.subheadline)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.blue.opacity(0.05))
        .cornerRadius(8)
    }
}

struct SubjectCard: View {
    let title: String
    let score: String
    let topics: [String]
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

            ForEach(topics, id: \.self) { topic in
                HStack {
                    Image(systemName: "circle.fill")
                        .font(.system(size: 6))
                        .foregroundColor(color)
                    Text(topic)
                        .font(.subheadline)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    CS408View()
        .modelContainer(for: Note.self, inMemory: true)
}
