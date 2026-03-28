# AI 助手模型配置更新

## 更新时间
2026-03-10

## 更新内容

### 1. 移除聊天界面的模型选择器
- 从 ChatInputView 底部移除了模型选择下拉菜单
- 改为显示当前使用的模型名称（只读）

### 2. 更新 AIService
- 使用 `@AppStorage` 从系统设置读取配置
- 读取 `apiKey`、`apiEndpoint`、`modelName`
- 移除了 `selectedModel` 和 `availableModels` 属性

### 3. 增强设置页面

#### 新增模型选择器
支持以下模型：

**Claude (Anthropic)**
- claude-3-5-sonnet-20241022
- claude-3-opus-20240229
- claude-3-haiku-20240307

**OpenAI**
- gpt-4-turbo-preview
- gpt-4
- gpt-3.5-turbo

**智谱 AI**
- glm-4-plus
- glm-4

**DeepSeek**
- deepseek-chat
- deepseek-coder

#### 快速配置按钮
- Claude (Anthropic) - 自动配置 Anthropic API 端点
- 智谱 AI - 自动配置智谱 API 端点
- OpenAI - 自动配置 OpenAI API 端点
- DeepSeek - 自动配置 DeepSeek API 端点

#### 改进的界面
- 使用 Picker 组件选择模型
- 显示当前选中的模型名称
- 更新了说明文字，支持多个 AI 提供商

## 使用方式

1. 打开设置页面（侧边栏 → 设置）
2. 在"AI 助手设置"部分：
   - 输入 API Key
   - 选择或输入 API 端点
   - 从下拉菜单选择模型
   - 或点击快速配置按钮自动设置
3. 点击"测试连接"验证配置
4. 返回 AI 助手页面，底部会显示当前使用的模型

## 技术实现

### AIService.swift
```swift
@AppStorage("apiKey") private var apiKey = ""
@AppStorage("apiEndpoint") private var apiEndpoint = "https://api.anthropic.com"
@AppStorage("modelName") private var modelName = "claude-3-5-sonnet-20241022"
```

### ChatInputView.swift
```swift
@AppStorage("modelName") private var modelName = "claude-3-5-sonnet-20241022"

// 底部显示当前模型（只读）
HStack(spacing: 4) {
    Image(systemName: "cpu")
    Text(modelName)
}
```

### SettingsView.swift
```swift
Picker("选择模型", selection: $modelName) {
    Text("Claude 3.5 Sonnet").tag("claude-3-5-sonnet-20241022")
    Text("GPT-4 Turbo").tag("gpt-4-turbo-preview")
    // ... 更多模型
}
```

## 优势

✅ **集中管理** - 所有 AI 配置在设置页面统一管理
✅ **多模型支持** - 支持 Claude、OpenAI、智谱 AI、DeepSeek 等
✅ **快速切换** - 通过快速配置按钮一键切换提供商
✅ **清晰界面** - 聊天界面更简洁，只显示当前模型
✅ **持久化** - 使用 AppStorage 自动保存配置

## 构建状态

✅ 编译成功
✅ 无错误
✅ 所有功能正常
