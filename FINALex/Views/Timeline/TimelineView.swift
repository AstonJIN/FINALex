//
//  TimelineView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI

struct TimelineView: View {
    let timelineData = [
        TimelineItem(
            date: "2026年3月-6月",
            title: "基础构建期",
            description: "打好数学和英语基础，408开始入门",
            details: [
                "数学：同济高数上下册精读，线性代数",
                "英语：每天背单词200个，2010-2015真题精读",
                "408：王道数据结构全部，组原前三章",
                "目标：高数线代精读一遍，单词2000+，数据结构完成"
            ],
            phase: .foundation
        ),
        TimelineItem(
            date: "2026年7月-9月",
            title: "强化突破期",
            description: "全天备考，每天8小时，系统强化，真题入手",
            details: [
                "数学：张宇18讲，李永乐全书，近15年真题",
                "英语：2016-2025真题精做，作文模板",
                "408：四科第二轮，王道模拟题，近10年真题",
                "政治：9月启动，肖秀荣精讲精练+1000题",
                "目标：数学真题120+，英语阅读80%+，408真题100+"
            ],
            phase: .intensive
        ),
        TimelineItem(
            date: "2026年10月-12月",
            title: "冲刺决战期",
            description: "查漏补缺，保持状态，稳定发挥",
            details: [
                "数学：模拟题，专项训练薄弱章节",
                "英语：二刷近5年真题，作文押题",
                "408：错题本集中复习，算法手写练习",
                "政治：1000题二刷，腿姐技巧班，肖八肖四",
                "12月：只看错题本，背肖四大题，保持状态"
            ],
            phase: .sprint
        ),
        TimelineItem(
            date: "2026年12月20-21日",
            title: "初试考试",
            description: "20日：政治+英语二 | 21日：数学二+408",
            details: [
                "考前两天：不学新内容，浏览错题本",
                "确认考场位置、准考证、身份证",
                "早睡早起，调整作息",
                "目标：政治70+，英语75+，数学120+，408 105+"
            ],
            phase: .exam
        )
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                Text("备考时间线")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.horizontal)

                ForEach(timelineData) { item in
                    TimelineItemView(item: item)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("备考时间线")
    }
}

struct TimelineItem: Identifiable {
    let id = UUID()
    let date: String
    let title: String
    let description: String
    let details: [String]
    let phase: Phase

    enum Phase {
        case foundation, intensive, sprint, exam

        var color: Color {
            switch self {
            case .foundation: return .blue
            case .intensive: return .orange
            case .sprint: return .red
            case .exam: return .purple
            }
        }
    }
}

struct TimelineItemView: View {
    let item: TimelineItem

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            VStack {
                Circle()
                    .fill(item.phase.color)
                    .frame(width: 16, height: 16)
                Rectangle()
                    .fill(item.phase.color.opacity(0.3))
                    .frame(width: 2)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(item.date)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(item.title)
                    .font(.title2)
                    .fontWeight(.bold)
                Text(item.description)
                    .foregroundColor(.secondary)

                Divider()
                    .padding(.vertical, 4)

                VStack(alignment: .leading, spacing: 6) {
                    ForEach(item.details, id: \.self) { detail in
                        HStack(alignment: .top, spacing: 8) {
                            Text("•")
                                .foregroundColor(item.phase.color)
                            Text(detail)
                                .font(.subheadline)
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(item.phase.color.opacity(0.1))
            .cornerRadius(12)
        }
        .padding(.horizontal)
    }
}

#Preview {
    TimelineView()
}
