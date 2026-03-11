# FINALex - 考研知识库管理系统

<div align="center">

**一款专为考研学生打造的全功能学习管理 macOS 应用**

[![Swift](https://img.shields.io/badge/Swift-5.9-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-macOS%2014.0+-lightgrey.svg)](https://www.apple.com/macos)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

</div>

---

## 📖 项目简介

FINALex 是一款面向考研学生的综合学习管理系统，专为备考华东师范大学计算机技术专硕（085404）等院校设计。应用集成了笔记管理、待办事项、错题本、AI 助手、书架管理等多个功能模块，帮助学生高效组织学习内容，追踪备考进度。

### 核心特性

- **🏠 智能首页**：考研倒计时、学习统计、今日待办一目了然
- **📝 富文本笔记**：支持 Markdown、LaTeX 数学公式、代码高亮
- **✅ 待办管理**：日历视图、番茄钟计时、附件支持
- **❌ 错题本**：按科目分类管理错题，支持标签和难度标记
- **🤖 AI 助手**：集成 Claude/OpenAI/DeepSeek，支持 RAG 知识库检索
- **📚 电子书架**：PDF 阅读器，管理考研教材和资料
- **📊 学科模块**：数学、英语、408、政治专项内容展示
- **🎨 精美 UI**：Mesh Gradient 背景、毛玻璃效果、流畅动画

---

## 🎯 适用人群

- 备考计算机类研究生考试的学生
- 需要系统化管理学习资料的考研党
- 希望使用 AI 辅助学习的用户
- 追求高效学习工具的 macOS 用户

---

## 🚀 功能详解

### 1. 首页（Home）

- **考研倒计时**：大字号显示距离考试天数，实时更新
- **统计卡片**：笔记总数、待办事项、错题数量动态统计
- **今日待办**：快速查看未完成的待办事项
- **目标院校信息**：显示目标院校、专业代码、历年分数线

### 2. 笔记系统（Notes）

- **富文本编辑器**：
  - 支持粗体、斜体、下划线、删除线
  - 标题层级（H1-H6）
  - 有序/无序列表
  - 代码块和行内代码
  - LaTeX 数学公式渲染（通过 MathJax）
- **独立窗口编辑**：双击笔记在新窗口打开，支持多窗口同时编辑
- **科目分类**：按数学、英语、408、政治等科目组织
- **全文搜索**：快速检索笔记内容

### 3. 待办事项（Todo）

- **日历视图**：按日期查看和管理待办
- **详情面板**：
  - 标题、描述、截止日期
  - 优先级标记（高/中/低）
  - 附件上传（图片、文档）
  - 番茄钟计时器（25分钟工作 + 5分钟休息）
- **附件管理**：支持图片预览和文件下载
- **完成状态追踪**：勾选完成，自动统计

### 4. AI 助手（Assistant）

- **多模型支持**：
  - Claude（Anthropic）
  - OpenAI GPT-4/GPT-3.5
  - DeepSeek
- **RAG 知识库增强**：
  - 基于 BM25 算法的文本检索
  - 自动从考研教材中提取相关内容
  - 支持按科目过滤检索结果
- **会话管理**：
  - 多会话支持，按项目分组
  - 会话历史保存
  - Markdown 渲染消息
- **Artifacts 面板**：展示 AI 生成的代码、图表等结构化内容

### 5. 错题本（Wrong Answers）

- **科目分类**：数学、英语、408、政治
- **详细记录**：
  - 题目内容
  - 错误答案和正确答案
  - 知识点标签
  - 难度等级
  - 错误原因分析
- **复习追踪**：记录复习次数和最后复习时间

### 6. 电子书架（Bookshelf）

- **PDF 管理**：
  - 添加本地 PDF 文件
  - 按科目分类
  - 阅读进度保存
- **内置阅读器**：
  - 页面导航
  - 缩放控制
  - 全屏阅读模式

### 7. 学科模块

- **数学二（Math）**：章节知识点、考频分析、备考策略
- **英语二（English）**：题型分值、词汇要求、写作模板
- **408 计算机基础（CS408）**：四科分值分布、重点章节
- **思想政治（Politics）**：模块分值、推荐书目、时间节点

### 8. 院校信息（ECNU）

- 华东师范大学 085404 专业详情
- 历年分数线和录取数据
- 复试内容和要求
- 备考时间线规划

### 9. 每日打卡（Daily Check-in）

- 记录每日学习时长
- 学习内容摘要
- 心情和状态记录
- 连续打卡天数统计

### 10. 时间线（Timeline）

- 备考阶段划分（基础/强化/冲刺）
- 关键时间节点提醒
- 学习进度可视化

### 11. 设置（Settings）

- **AI 配置**：
  - 选择 AI 模型（Claude/OpenAI/DeepSeek）
  - API Key 管理
  - 模型参数调整（温度、最大 Token）
- **个性化定制**：
  - 主题色调整
  - 字体大小设置
  - 背景效果开关
- **用户信息**：
  - 姓名、学校、专业
  - 目标院校和考试日期

---

## 🛠️ 技术栈

### 核心框架
- **SwiftUI**：声明式 UI 框架
- **SwiftData**：数据持久化（替代 Core Data）
- **Combine**：响应式编程

### 关键技术
- **PDFKit**：PDF 渲染和阅读
- **WKWebView**：Markdown 和 MathJax 渲染
- **URLSession**：网络请求（AI API 调用）
- **FileManager**：文件和附件管理
- **UserDefaults**：配置存储

### AI 集成
- Anthropic Claude API
- OpenAI API
- DeepSeek API
- 自研 RAG 检索系统（BM25 算法）

### UI 特效
- Mesh Gradient 动态背景
- 毛玻璃材质（.regularMaterial）
- 流畅动画和过渡效果
- 悬停交互反馈

---

## 📦 安装与运行

### 系统要求
- macOS 14.0 (Sonoma) 或更高版本
- Xcode 15.0 或更高版本
- Swift 5.9+

### 安装步骤

1. **克隆仓库**
```bash
git clone https://github.com/yourusername/FINALex.git
cd FINALex
```

2. **打开项目**
```bash
open FINALex.xcodeproj
```

3. **配置 AI API Key**（可选）
   - 运行应用后进入「设置」页面
   - 选择 AI 模型并输入对应的 API Key
   - 支持的模型：
     - Claude：需要 Anthropic API Key
     - OpenAI：需要 OpenAI API Key
     - DeepSeek：需要 DeepSeek API Key

4. **构建 RAG 索引**（可选）
   - 如需使用 RAG 知识库功能，需要先构建索引
   - 将考研教材 PDF 放入 `BookList_MD/` 目录
   - 运行 Python 脚本生成索引：
   ```bash
   python build_rag_index.py
   ```
   - 将生成的 `rag_index.json` 添加到 Xcode 项目

5. **运行应用**
   - 在 Xcode 中选择目标设备（My Mac）
   - 点击运行按钮（⌘R）

---

## 📂 项目结构

```
FINALex/
├── FINALex/
│   ├── FINALexApp.swift          # 应用入口
│   ├── ContentView.swift         # 主视图（导航框架）
│   ├── Models/                   # 数据模型
│   │   ├── Note.swift           # 笔记模型
│   │   ├── Todo.swift           # 待办模型
│   │   ├── TodoAttachment.swift # 附件模型
│   │   ├── ChatSession.swift    # 聊天会话
│   │   ├── ChatMessage.swift    # 聊天消息
│   │   ├── ChatProject.swift    # 聊天项目
│   │   ├── KnowledgePoint.swift # 知识点
│   │   ├── WrongAnswer.swift    # 错题
│   │   ├── DailyLog.swift       # 每日日志
│   │   └── AppConfig.swift      # 应用配置
│   ├── Views/                    # 视图组件
│   │   ├── Home/                # 首页
│   │   ├── Notes/               # 笔记系统
│   │   ├── Todo/                # 待办事项
│   │   ├── Assistant/           # AI 助手
│   │   ├── WrongAnswers/        # 错题本
│   │   ├── Bookshelf/           # 书架
│   │   ├── DailyCheckIn/        # 每日打卡
│   │   ├── Timeline/            # 时间线
│   │   ├── Subjects/            # 学科模块
│   │   ├── Schools/             # 院校信息
│   │   ├── Settings/            # 设置
│   │   ├── Sidebar/             # 侧边栏
│   │   └── Shared/              # 共享组件
│   ├── Services/                 # 业务逻辑
│   │   ├── AIService.swift      # AI 服务
│   │   ├── RAGService.swift     # RAG 检索
│   │   ├── ChatService.swift    # 聊天服务
│   │   ├── AttachmentService.swift # 附件管理
│   │   ├── CalendarService.swift   # 日历服务
│   │   ├── PomodoroTimer.swift     # 番茄钟
│   │   └── AppConfigStore.swift    # 配置管理
│   ├── Info.plist               # 应用配置
│   └── FINALex.entitlements     # 权限配置
├── BookList_MD/                  # 教材 Markdown（用于 RAG）
├── rag_index.json               # RAG 索引文件
└── README.md                    # 本文件
```

---

## 🎨 界面预览

### 首页
- 大字号考研倒计时
- 三格统计卡片（笔记/待办/错题）
- 今日待办快速查看

### 笔记编辑器
- 富文本工具栏
- 实时 Markdown 预览
- LaTeX 公式渲染

### AI 助手
- 左侧会话列表
- 中间聊天区域
- 右侧 Artifacts 面板

### 待办详情
- 日历选择器
- 优先级标记
- 附件上传和预览
- 番茄钟计时器

---

## 🔧 配置说明

### AI 模型配置

应用支持三种 AI 模型，需要在设置中配置对应的 API Key：

1. **Claude（推荐）**
   - 模型：claude-3-5-sonnet-20241022
   - API 地址：https://api.anthropic.com/v1/messages
   - 获取 Key：https://console.anthropic.com/

2. **OpenAI**
   - 模型：gpt-4-turbo-preview / gpt-3.5-turbo
   - API 地址：https://api.openai.com/v1/chat/completions
   - 获取 Key：https://platform.openai.com/

3. **DeepSeek**
   - 模型：deepseek-chat
   - API 地址：https://api.deepseek.com/v1/chat/completions
   - 获取 Key：https://platform.deepseek.com/

### RAG 知识库配置

RAG（Retrieval-Augmented Generation）功能可以让 AI 基于考研教材内容回答问题：

1. 准备教材 Markdown 文件（放入 `BookList_MD/` 目录）
2. 运行 `build_rag_index.py` 生成索引
3. 将 `rag_index.json` 添加到 Xcode 项目的 Resources
4. 应用启动时会自动加载索引

---

## 📚 数据模型

### Note（笔记）
- `title`: 标题
- `content`: Markdown 内容
- `subject`: 科目（数学/英语/408/政治）
- `createdAt`: 创建时间
- `updatedAt`: 更新时间

### Todo（待办）
- `title`: 标题
- `desc`: 描述
- `dueDate`: 截止日期
- `priority`: 优先级（高/中/低）
- `isCompleted`: 是否完成
- `attachments`: 附件列表

### WrongAnswer（错题）
- `subject`: 科目
- `question`: 题目内容
- `wrongAnswer`: 错误答案
- `correctAnswer`: 正确答案
- `tags`: 知识点标签
- `difficulty`: 难度（简单/中等/困难）
- `reviewCount`: 复习次数

### ChatSession（聊天会话）
- `title`: 会话标题
- `messages`: 消息列表
- `project`: 所属项目
- `createdAt`: 创建时间

---

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

### 开发规范
- 遵循 Swift 官方代码风格
- 使用 SwiftUI 声明式语法
- 保持代码简洁和可读性
- 添加必要的注释

### 提交流程
1. Fork 本仓库
2. 创建特性分支（`git checkout -b feature/AmazingFeature`）
3. 提交更改（`git commit -m 'Add some AmazingFeature'`）
4. 推送到分支（`git push origin feature/AmazingFeature`）
5. 开启 Pull Request

---

## 📄 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

---

## 🙏 致谢

- [Anthropic Claude](https://www.anthropic.com/) - AI 助手核心
- [OpenAI](https://openai.com/) - GPT 模型支持
- [DeepSeek](https://www.deepseek.com/) - 国产 AI 模型
- [SwiftUI](https://developer.apple.com/xcode/swiftui/) - 界面框架
- [PDFKit](https://developer.apple.com/documentation/pdfkit) - PDF 渲染

---

## 📮 联系方式

- 作者：Jance
- 项目地址：https://github.com/yourusername/FINALex
- 问题反馈：https://github.com/yourusername/FINALex/issues

---

## 🎓 备考资源

### 推荐书目
- **数学二**：同济高数、李永乐复习全书、张宇高数18讲
- **英语二**：王道英语二真题、王江涛写作
- **408**：王道四件套（数据结构、组原、操作系统、计算机网络）
- **政治**：肖秀荣精讲精练、肖四肖八

### 目标院校
- 华东师范大学 085404 计算机技术（专硕）
- 近五年复试线均值：334.6 分
- 建议目标分数：370 分以上

---

<div align="center">

**祝所有考研学子金榜题名！🎉**

Made with ❤️ by Jance

</div>
