# iOS Target 配置步骤指南

## 步骤 1：将 FINALex_ios/ 文件夹中的 .swift 文件添加到 iOS Target

### 方法 1：在 Xcode 项目导航器中添加（推荐）

1. **打开 Xcode 项目**
   - 双击 `FINALex.xcodeproj` 打开项目

2. **选择 iOS Target**
   - 在左侧项目导航器中，点击最顶部的 `FINALex` 项目图标（蓝色图标）
   - 在中间区域会显示 TARGETS 列表
   - 选择 `FINALex_ios` target

3. **添加文件到 Target**
   - 点击 `Build Phases` 标签页
   - 展开 `Compile Sources` 部分
   - 点击左下角的 `+` 按钮
   - 在弹出的文件选择器中，找到并选择 `FINALex_ios` 文件夹下的所有 .swift 文件：
     - FINALexIOSApp.swift
     - iOSRootView.swift
     - HomeTab.swift
     - StudyTab.swift
     - ToolsTab.swift
     - AssistantTab.swift
     - ProfileTab.swift
     - iOSNotesView.swift
     - iOSTodoView.swift
     - iOSWrongAnswerView.swift
     - iOSDailyLogView.swift
     - PomodoroView.swift
     - PomodoroService.swift
     - CircularProgress.swift
   - 点击 `Add` 按钮

### 方法 2：通过 File Inspector 添加（逐个文件）

1. **在项目导航器中选择文件**
   - 在左侧导航器中，展开 `FINALex_ios` 文件夹
   - 点击选中一个 .swift 文件

2. **打开 File Inspector**
   - 按 `⌘⌥1` 或点击右侧面板顶部的文件图标
   - 或者选择菜单 `View` → `Inspectors` → `File`

3. **勾选 Target Membership**
   - 在 File Inspector 中找到 `Target Membership` 部分
   - 勾选 `FINALex_ios` 复选框
   - 对 FINALex_ios 文件夹中的每个 .swift 文件重复此操作

---

## 步骤 2：配置共享的 Models 和 Services 文件的 Target Membership

### 需要添加到 iOS Target 的文件列表

#### Models 文件夹（全部添加）
在项目导航器中找到 `FINALex/Models/` 文件夹，为以下每个文件添加 iOS Target：

1. **选择文件** → 打开 File Inspector (⌘⌥1)
2. **勾选 Target Membership** 中的 `FINALex_ios`

需要配置的文件：
- ✅ AppConfig.swift
- ✅ Note.swift
- ✅ Todo.swift
- ✅ TodoAttachment.swift
- ✅ WrongAnswer.swift
- ✅ DailyLog.swift
- ✅ ChatSession.swift
- ✅ ChatMessage.swift
- ✅ ChatProject.swift
- ✅ KnowledgePoint.swift

#### Services 文件夹（全部添加）
在项目导航器中找到 `FINALex/Services/` 文件夹，为以下每个文件添加 iOS Target：

- ✅ AIService.swift
- ✅ AppConfigStore.swift
- ✅ AttachmentService.swift（已包含平台条件编译）
- ✅ CalendarService.swift
- ✅ ChatService.swift
- ✅ ContentImporter.swift
- ✅ PomodoroTimer.swift（macOS 专用，iOS 使用 PomodoroService.swift）
- ✅ RAGService.swift

#### Resources 文件
- ✅ FINALex/rag_index.json

### 快速批量添加方法

1. **选择多个文件**
   - 在项目导航器中，按住 `⌘` 键
   - 依次点击需要添加的文件（可以多选）

2. **打开 File Inspector**
   - 按 `⌘⌥1`

3. **勾选 Target Membership**
   - 在右侧 File Inspector 中找到 `Target Membership`
   - 勾选 `FINALex_ios`
   - 所有选中的文件都会被添加到 iOS Target

---

## 步骤 3：配置 iOS Target 设置

### 3.1 General 设置

1. 选择 `FINALex_ios` target
2. 点击 `General` 标签页
3. 检查以下设置：
   - **Display Name**: FINALex
   - **Bundle Identifier**: com.yourname.finalex.ios（根据你的实际情况修改）
   - **Version**: 1.0
   - **Build**: 1
   - **Deployment Target**: iOS 17.0 或更高
   - **Supported Destinations**: iPhone, iPad

### 3.2 Info 设置

1. 点击 `Info` 标签页
2. 确认 `Custom iOS Target Properties` 包含权限描述：
   - Privacy - Calendars Usage Description
   - Privacy - Photo Library Usage Description
   - Privacy - Camera Usage Description
   - Privacy - Microphone Usage Description

如果没有，可以手动添加或使用 `FINALex_ios/Info.plist` 文件。

### 3.3 Build Settings

1. 点击 `Build Settings` 标签页
2. 搜索 `Swift Language Version`
   - 确保设置为 `Swift 5` 或更高

3. 搜索 `iOS Deployment Target`
   - 设置为 `iOS 17.0` 或更高

---

## 步骤 4：编译测试

### 4.1 选择模拟器

1. 在 Xcode 顶部工具栏，点击 Scheme 选择器（左侧）
2. 选择 `FINALex_ios` scheme
3. 点击设备选择器（右侧）
4. 选择一个 iOS 模拟器，例如：
   - iPhone 15 Pro
   - iPhone 15
   - iPad Pro (12.9-inch)

### 4.2 编译项目

1. 按 `⌘B` 或点击菜单 `Product` → `Build`
2. 等待编译完成
3. 查看编译输出，检查是否有错误

### 4.3 运行项目

1. 按 `⌘R` 或点击左上角的播放按钮
2. 等待模拟器启动
3. 应用应该会自动安装并运行

---

## 常见编译错误及解决方案

### 错误 1: "Cannot find type 'Note' in scope"

**原因**: Models 文件未添加到 iOS Target

**解决方案**:
1. 找到报错的 Model 文件（如 Note.swift）
2. 选中文件，打开 File Inspector (⌘⌥1)
3. 勾选 `Target Membership` 中的 `FINALex_ios`

### 错误 2: "Use of unresolved identifier 'sharedModelContainer'"

**原因**: FINALexIOSApp.swift 中的 sharedModelContainer 未定义

**解决方案**:
- 确保 FINALexIOSApp.swift 已添加到 iOS Target
- 检查文件中是否包含 sharedModelContainer 的定义

### 错误 3: "Module 'AppKit' not found"

**原因**: iOS 不支持 AppKit

**解决方案**:
- 检查 AttachmentService.swift 是否已包含条件编译
- 确保使用 `#if os(macOS)` 包裹 AppKit 相关代码

### 错误 4: "No such module 'SwiftData'"

**原因**: iOS Deployment Target 版本过低

**解决方案**:
1. 选择 `FINALex_ios` target
2. 点击 `Build Settings`
3. 搜索 `iOS Deployment Target`
4. 设置为 `iOS 17.0` 或更高

### 错误 5: 资源文件找不到

**原因**: rag_index.json 未添加到 iOS Target

**解决方案**:
1. 在项目导航器中找到 `FINALex/rag_index.json`
2. 选中文件，打开 File Inspector (⌘⌥1)
3. 勾选 `Target Membership` 中的 `FINALex_ios`

---

## 验证清单

编译成功后，检查以下功能：

### 基础功能
- [ ] 应用启动正常
- [ ] TabView 五个 Tab 可以切换
- [ ] 首页倒计时显示正确

### 数据功能
- [ ] 可以创建笔记
- [ ] 可以创建待办事项
- [ ] 可以添加错题
- [ ] 可以进行每日打卡

### AI 功能
- [ ] AI 助手界面显示正常
- [ ] 可以发送消息（需要配置 API Key）
- [ ] RAG 知识库加载成功

### UI 功能
- [ ] 所有界面布局正常
- [ ] 导航正常工作
- [ ] 没有布局错误或重叠

---

## 提示

1. **批量选择技巧**: 在项目导航器中，可以按住 `⌘` 键多选文件，然后一次性配置 Target Membership

2. **快速查找文件**: 按 `⌘⇧O` 打开快速打开面板，输入文件名快速定位

3. **清理构建**: 如果遇到奇怪的编译错误，尝试：
   - `⌘⇧K` (Product → Clean Build Folder)
   - 删除 DerivedData: `⌘⌥⇧K`

4. **查看编译日志**: 点击 Xcode 右上角的警告/错误图标，查看详细的编译信息

---

**创建日期**: 2026-03-11
**适用版本**: Xcode 15+, iOS 17.0+
