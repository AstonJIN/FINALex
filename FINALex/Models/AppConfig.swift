import Foundation
import Observation

// MARK: - Main Config
struct AppConfig: Codable, Equatable {
    var user: UserConfig = .default
    var school: SchoolConfig = .default
    var subjects: SubjectsConfig = .default
    var timeline: [TimelinePhase] = TimelinePhase.defaults
    var assistant: AssistantConfig = .default
    var quickPrompts: [QuickPrompt] = QuickPrompt.defaults

    static var `default`: AppConfig { AppConfig() }
}

// MARK: - User Config
struct UserConfig: Codable, Equatable {
    var name: String = "备考同学"
    var currentSchool: String = "安徽师范大学"
    var major: String = "计算机科学与技术"
    var grade: String = "大三"
    var examDate: Date = {
        Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 20))!
    }()

    static var `default`: UserConfig { UserConfig() }
}

// MARK: - School Config
struct SchoolConfig: Codable, Equatable {
    var name: String = "华东师范大学"
    var shortName: String = "ECNU"
    var majorCode: String = "085404"
    var majorName: String = "计算机技术"
    var degree: String = "专业学位硕士"
    var duration: String = "3年"
    var tuition: String = "7.5万元"
    var location: String = "上海市"
    var category: String = "985 / 211 / 双一流"
    var websiteURL: String = "https://cs.ecnu.edu.cn"
    var contactPhone: String = "021-54344721"
    var admissionLines: [AdmissionLine] = AdmissionLine.defaults
    var retest: RetestConfig = .default
    var examSubjects: [ExamSubject] = ExamSubject.defaults

    static var `default`: SchoolConfig { SchoolConfig() }
}

struct AdmissionLine: Codable, Identifiable, Equatable {
    var id = UUID()
    var year: String
    var scoreLine: Int
    var enterRetest: Int
    var admitted: Int
    var note: String = ""
}

extension AdmissionLine {
    static var defaults: [AdmissionLine] {[
        AdmissionLine(year: "2025", scoreLine: 340, enterRetest: 30, admitted: 21),
        AdmissionLine(year: "2024", scoreLine: 340, enterRetest: 30, admitted: 21),
        AdmissionLine(year: "2023", scoreLine: 333, enterRetest: 26, admitted: 17),
        AdmissionLine(year: "2022", scoreLine: 349, enterRetest: 33, admitted: 22),
    ]}
}

struct RetestConfig: Codable, Equatable {
    var totalScore: Int = 500
    var passLine: Int = 300
    var components: [RetestComponent] = RetestComponent.defaults
    var initialToRetestRatio: String = "50% : 50%"
    var description: String = "上机编程考试 + 综合口试 + 英语口语"

    static var `default`: RetestConfig { RetestConfig() }
}

struct RetestComponent: Codable, Identifiable, Equatable {
    var id = UUID()
    var name: String
    var baseScore: Int
    var multiplier: Double
    var description: String
}

extension RetestComponent {
    static var defaults: [RetestComponent] {[
        RetestComponent(name: "上机编程", baseScore: 100, multiplier: 2.0, description: "C/C++/Java/Python，2.5小时"),
        RetestComponent(name: "综合口试", baseScore: 100, multiplier: 2.0, description: "专业知识、学习能力、创新能力"),
        RetestComponent(name: "英语口语", baseScore: 100, multiplier: 1.0, description: "专业英文材料翻译+对话"),
    ]}
}

struct ExamSubject: Codable, Identifiable, Equatable {
    var id = UUID()
    var code: String
    var name: String
    var fullScore: Int
    var targetScore: Int
    var color: String
}

extension ExamSubject {
    static var defaults: [ExamSubject] {[
        ExamSubject(code: "101", name: "思想政治理论", fullScore: 100, targetScore: 70, color: "red"),
        ExamSubject(code: "204", name: "英语（二）", fullScore: 100, targetScore: 75, color: "blue"),
        ExamSubject(code: "302", name: "数学（二）", fullScore: 150, targetScore: 120, color: "orange"),
        ExamSubject(code: "408", name: "计算机学科专业基础", fullScore: 150, targetScore: 105, color: "green"),
    ]}
}

// MARK: - Subjects Config
struct SubjectsConfig: Codable, Equatable {
    var math: SubjectDetail = SubjectDetail.mathDefault
    var english: SubjectDetail = SubjectDetail.englishDefault
    var cs408: SubjectDetail = SubjectDetail.cs408Default
    var politics: SubjectDetail = SubjectDetail.politicsDefault

    static var `default`: SubjectsConfig { SubjectsConfig() }
}

struct SubjectDetail: Codable, Equatable {
    var name: String
    var description: String
    var chapters: [Chapter]
    var books: [BookItem]
    var tips: [String]
}

struct Chapter: Codable, Identifiable, Equatable {
    var id = UUID()
    var title: String
    var keyPoints: [String]
    var importance: Int
}

struct BookItem: Codable, Identifiable, Equatable {
    var id = UUID()
    var title: String
    var author: String
    var phase: String
    var owned: Bool = false
}

extension SubjectDetail {
    static var mathDefault: SubjectDetail {
        SubjectDetail(
            name: "数学（二）",
            description: "高等数学、线性代数",
            chapters: [],
            books: [],
            tips: ["重视基础概念", "多做真题", "总结错题"]
        )
    }

    static var englishDefault: SubjectDetail {
        SubjectDetail(
            name: "英语（二）",
            description: "阅读理解、翻译、写作",
            chapters: [],
            books: [],
            tips: ["每日背单词", "精读真题", "积累作文模板"]
        )
    }

    static var cs408Default: SubjectDetail {
        SubjectDetail(
            name: "408计算机学科专业基础",
            description: "数据结构、计算机组成原理、操作系统、计算机网络",
            chapters: [],
            books: [],
            tips: ["理解原理", "手写代码", "画图辅助记忆"]
        )
    }

    static var politicsDefault: SubjectDetail {
        SubjectDetail(
            name: "思想政治理论",
            description: "马原、毛中特、史纲、思修法基、时政",
            chapters: [],
            books: [],
            tips: ["9月开始", "跟肖秀荣", "背肖四大题"]
        )
    }
}

// MARK: - Timeline
struct TimelinePhase: Codable, Identifiable, Equatable {
    var id = UUID()
    var name: String
    var startDate: Date
    var endDate: Date
    var color: String
    var dailyHours: Double
    var tasks: [PhaseTask]
    var milestone: String
}

struct PhaseTask: Codable, Identifiable, Equatable {
    var id = UUID()
    var subject: String
    var description: String
    var hoursPerDay: Double
}

extension TimelinePhase {
    static var defaults: [TimelinePhase] {
        let cal = Calendar.current
        let y2026 = { (m: Int, d: Int) in
            cal.date(from: DateComponents(year: 2026, month: m, day: d))!
        }
        return [
            TimelinePhase(
                name: "基础期",
                startDate: y2026(3, 10),
                endDate: y2026(6, 30),
                color: "blue",
                dailyHours: 4,
                tasks: [
                    PhaseTask(subject: "数学", description: "同济高数精读，每章课后题", hoursPerDay: 1.5),
                    PhaseTask(subject: "英语", description: "每日200词，精读英二真题阅读", hoursPerDay: 1),
                    PhaseTask(subject: "408", description: "王道数据结构+组原", hoursPerDay: 1.5),
                ],
                milestone: "高数+线代精读完毕，数据结构全部完成"
            ),
            TimelinePhase(
                name: "强化期",
                startDate: y2026(7, 1),
                endDate: y2026(9, 15),
                color: "orange",
                dailyHours: 9,
                tasks: [
                    PhaseTask(subject: "数学", description: "张宇18讲+30讲，真题2015-2022", hoursPerDay: 3.5),
                    PhaseTask(subject: "英语", description: "真题精做，作文模板", hoursPerDay: 1.5),
                    PhaseTask(subject: "408", description: "四科第二轮+王道题", hoursPerDay: 3),
                    PhaseTask(subject: "政治", description: "9月：肖秀荣精讲+1000题", hoursPerDay: 1),
                ],
                milestone: "数学真题均分120+，408真题均分100+"
            ),
            TimelinePhase(
                name: "冲刺期",
                startDate: y2026(9, 16),
                endDate: y2026(12, 10),
                color: "red",
                dailyHours: 10,
                tasks: [
                    PhaseTask(subject: "数学", description: "错题本复习，模拟卷", hoursPerDay: 2.5),
                    PhaseTask(subject: "英语", description: "二刷真题，押题作文", hoursPerDay: 1.5),
                    PhaseTask(subject: "408", description: "真题二刷，手写代码", hoursPerDay: 3),
                    PhaseTask(subject: "政治", description: "1000题错题，肖八肖四", hoursPerDay: 2),
                ],
                milestone: "全科模拟2次，稳定在目标分"
            ),
            TimelinePhase(
                name: "决战期",
                startDate: y2026(12, 11),
                endDate: y2026(12, 19),
                color: "purple",
                dailyHours: 6,
                tasks: [
                    PhaseTask(subject: "全科", description: "只看错题本，不学新内容", hoursPerDay: 4),
                    PhaseTask(subject: "政治", description: "背肖四大题，早晚各一遍", hoursPerDay: 2),
                ],
                milestone: "调整状态，确认考场，早睡早起"
            ),
        ]
    }
}

// MARK: - Assistant Config
struct AssistantConfig: Codable, Equatable {
    var systemPrompt: String = """
你是一位专业的考研辅导助手，帮助备考华东师范大学085404计算机技术专硕。
初试科目：政治101、英语二204、数学二302、408计算机联考。
目标分数：370分以上。
"""
    var defaultModel: String = "glm-4-flash"
    var apiEndpoint: String = "https://open.bigmodel.cn/api/paas/v4/chat/completions"

    static var `default`: AssistantConfig { AssistantConfig() }
}

// MARK: - Quick Prompts
struct QuickPrompt: Codable, Identifiable, Equatable {
    var id = UUID()
    var title: String
    var icon: String
    var content: String
}

extension QuickPrompt {
    static var defaults: [QuickPrompt] {[
        QuickPrompt(title: "解题辅导", icon: "function", content: "帮我解一道数学二真题："),
        QuickPrompt(title: "408 知识点", icon: "cpu.fill", content: "解释408中的知识点："),
        QuickPrompt(title: "英语写作", icon: "pencil.and.scribble", content: "帮我写一篇考研英语二图表作文，图表内容是："),
        QuickPrompt(title: "备考建议", icon: "calendar.badge.clock", content: "给我制定本周学习计划"),
        QuickPrompt(title: "政治分析", icon: "doc.text.fill", content: "分析这道政治大题的答题要点："),
        QuickPrompt(title: "复试准备", icon: "person.fill.checkmark", content: "ECNU 085404 复试上机考试应该怎么准备？"),
    ]}
}
