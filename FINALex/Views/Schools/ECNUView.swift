//
//  ECNUView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI

struct ECNUView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 学校标题
                VStack(alignment: .leading, spacing: 8) {
                    Text("华东师范大学")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("计算机技术专硕 (085404)")
                        .font(.title2)
                        .foregroundColor(.secondary)
                }
                .padding()

                Divider()

                // 基本信息
                InfoSection(title: "基本信息") {
                    InfoRow(label: "学校类型", value: "985、211、双一流")
                    InfoRow(label: "所在地", value: "上海市普陀校区")
                    InfoRow(label: "学制", value: "3年")
                    InfoRow(label: "学费", value: "全日制 7.5万元（约2.5万/年）")
                    InfoRow(label: "计算机学科排名", value: "B+（教育部第四轮）")
                    InfoRow(label: "软件工程排名", value: "A")
                }

                // 考试科目
                InfoSection(title: "考试科目") {
                    InfoRow(label: "101", value: "思想政治理论")
                    InfoRow(label: "204", value: "英语二 ⚠️")
                    InfoRow(label: "302", value: "数学二 ⚠️")
                    InfoRow(label: "408", value: "计算机学科专业基础（统考）")
                }

                // 历年分数线（详细表格）
                VStack(alignment: .leading, spacing: 12) {
                    Text("历年复试分数线")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(spacing: 8) {
                        ScoreLineRow(year: "2025", score: "340", admitted: "30", enrolled: "21", ratio: "1:1.43", avgScore: "—")
                        ScoreLineRow(year: "2024", score: "340", admitted: "30", enrolled: "21", ratio: "1:1.43", avgScore: "—")
                        ScoreLineRow(year: "2023", score: "333", admitted: "26", enrolled: "17", ratio: "1:1.53", avgScore: "366")
                        ScoreLineRow(year: "2022", score: "349", admitted: "33", enrolled: "22", ratio: "1:1.50", avgScore: "376")
                        ScoreLineRow(year: "2021", score: "349", admitted: "—", enrolled: "—", ratio: "—", avgScore: "—")

                        HStack {
                            Text("近5年均线")
                                .font(.subheadline)
                                .fontWeight(.bold)
                            Spacer()
                            Text("334.6分")
                                .font(.subheadline)
                                .fontWeight(.bold)
                                .foregroundColor(.red)
                        }
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(8)
                    }
                    .padding(.horizontal)
                }

                // 招生信息
                InfoSection(title: "招生信息（2025年）") {
                    InfoRow(label: "全日制（含推免）", value: "71人")
                    InfoRow(label: "其中推免", value: "约28人")
                    InfoRow(label: "统考实际名额", value: "约43人")
                    InfoRow(label: "非全日制", value: "54人")
                }

                // 目标分数建议
                VStack(alignment: .leading, spacing: 12) {
                    Text("目标分数建议")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("建议总分：370分以上较为稳妥")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("• 政治：70分")
                        Text("• 英语二：75分")
                        Text("• 数学二：120分（拉分科目）")
                        Text("• 408：105分（拉分科目）")
                    }
                    .padding()
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }

                // 复试内容
                VStack(alignment: .leading, spacing: 12) {
                    Text("复试内容（500分制）")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("上机编程考试：100分 × 2 = 200分")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("  C/C++/Java/Python，2.5小时")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Text("综合能力考核（口试）：100分 × 2 = 200分")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("  专业知识、学习能力、创新能力")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Text("英语听力口语：100分 × 1 = 100分")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("  抽取专业英文材料翻译+对话")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Divider()

                        Text("• 复试合格线：300分")
                        Text("• 最终录取：初试×0.5 + 复试×0.5")
                        Text("• 需准备：5-6分钟个人汇报PPT")
                    }
                    .padding()
                    .background(Color.purple.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }

                // 参考书目
                VStack(alignment: .leading, spacing: 12) {
                    Text("参考书目")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("408统考参考书：")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("• 数据结构：严蔚敏《数据结构》")
                        Text("• 计算机组成原理：唐朔飞《计算机组成原理》")
                        Text("• 操作系统：汤小丹《计算机操作系统》")
                        Text("• 计算机网络：谢希仁《计算机网络》")
                    }
                    .font(.body)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }

                // 联系方式
                InfoSection(title: "联系方式") {
                    InfoRow(label: "研招办电话", value: "021-54344721")
                    InfoRow(label: "研招网", value: "yjszs.ecnu.edu.cn")
                    InfoRow(label: "计算机学院", value: "cs.ecnu.edu.cn")
                }
            }
            .padding()
        }
        .navigationTitle("华东师范大学")
    }
}

struct ScoreLineRow: View {
    let year: String
    let score: String
    let admitted: String
    let enrolled: String
    let ratio: String
    let avgScore: String

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(year)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(width: 60, alignment: .leading)
                Text(score + "分")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                    .frame(width: 70, alignment: .leading)
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("进\(admitted) 录\(enrolled)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("复录比 \(ratio)")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
            .background(Color.gray.opacity(0.05))
            .cornerRadius(8)
        }
    }
}

struct InfoSection<Content: View>: View {
    let title: String
    let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .padding(.horizontal)

            VStack(spacing: 0) {
                content
            }
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
            .padding(.horizontal)
        }
    }
}

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
        .padding()
    }
}

#Preview {
    ECNUView()
}
