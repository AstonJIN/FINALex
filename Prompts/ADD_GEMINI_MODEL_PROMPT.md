# 新增 Gemini 模型支持
# 在现有 GLM 基础上增加 Google Gemini，用户可在 AI 助手中切换
# Claude Code 执行指令

---

## 修改 1：`Services/GLMService.swift` → 重命名为 `AIService.swift`

或者保持文件名不变，在内部扩展支持多服务商：

```swift
// 在 GLMService.swift 顶部新增模型枚举
enum AIModel: String, CaseIterable, Codable {
    // ── GLM 系列（智谱，免费）
    case glm4Flash  = "glm-4-flash"
    case glm4Air    = "glm-4-air"
    case glm4Plus   = "glm-4-plus"

    // ── Gemini 系列（Google，免费）
    case gemini20Flash     = "gemini-2.0-flash"
    case gemini20FlashLite = "gemini-2.0-flash-lite"
    case gemini15Flash     = "gemini-1.5-flash"

    var displayName: String {
        switch self {
        case .glm4Flash:        return "GLM-4 Flash"
        case .glm4Air:          return "GLM-4 Air"
        case .glm4Plus:         return "GLM-4 Plus"
        case .gemini20Flash:    return "Gemini 2.0 Flash"
        case .gemini20FlashLite:return "Gemini 2.0 Flash Lite"
        case .gemini15Flash:    return "Gemini 1.5 Flash"
        }
    }

    var provider: AIProvider {
        switch self {
        case .glm4Flash, .glm4Air, .glm4Plus:
            return .zhipu
        case .gemini20Flash, .gemini20FlashLite, .gemini15Flash:
            return .google
        }
    }

    var isFree: Bool {
        switch self {
        case .glm4Flash, .gemini20Flash, .gemini20FlashLite, .gemini15Flash:
            return true
        default:
            return false
        }
    }

    var rateLimit: String {
        switch self {
        case .glm4Flash:         return "永久免费"
        case .gemini20Flash:     return "1500次/天"
        case .gemini20FlashLite: return "1500次/天"
        case .gemini15Flash:     return "1500次/天"
        default:                 return "付费"
        }
    }
}

enum AIProvider {
    case zhipu
    case google

    var baseURL: String {
        switch self {
        case .zhipu:
            return "https://open.bigmodel.cn/api/paas/v4/chat/completions"
        case .google:
            return "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions"
        }
    }
}
```

---

## 修改 2：`GLMService.swift` 核心请求函数

在现有 `streamChat` 函数里，根据模型自动选择端点和 API Key：

```swift
actor GLMService {
    static let shared = GLMService()

    // ── API Keys（从 AppConfig 读取）
    private var glmAPIKey: String {
        AppConfigStore.shared.config.assistant.glmAPIKey
    }
    private var geminiAPIKey: String {
        AppConfigStore.shared.config.assistant.geminiAPIKey
    }

    // ── 根据模型获取对应配置
    private func endpoint(for model: AIModel) -> String {
        model.provider.baseURL
    }

    private func apiKey(for model: AIModel) -> String {
        switch model.provider {
        case .zhipu:  return glmAPIKey
        case .google: return geminiAPIKey
        }
    }

    // ── 流式请求（支持所有模型，格式统一为 OpenAI 兼容）
    func streamChat(
        messages: [[String: String]],
        model: AIModel,
        onToken: @escaping (String) -> Void,
        onComplete: @escaping () -> Void,
        onError: @escaping (String) -> Void
    ) {
        let key = apiKey(for: model)
        guard !key.isEmpty else {
            onError("请先在设置中填写 \(model.provider == .google ? "Gemini" : "GLM") API Key")
            return
        }

        let url = URL(string: endpoint(for: model))!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(key)", forHTTPHeaderField: "Authorization")

        let body: [String: Any] = [
            "model": model.rawValue,
            "messages": messages,
            "stream": true,
            "max_tokens": 2048,
            "temperature": 0.7
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        // SSE 流式处理（与现有逻辑相同）
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            // ... 现有 SSE 解析逻辑不变
        }
        task.resume()
    }
}
```

---

## 修改 3：`Models/AppConfig.swift` — AssistantConfig 加 Gemini Key

```swift
struct AssistantConfig: Codable {
    var systemPrompt: String = "你是考研辅导助手..."
    var defaultModel: AIModel = .gemini20Flash   // 默认改为 Gemini
    var glmAPIKey: String = ""
    var geminiAPIKey: String = ""               // ← 新增

    static var `default`: AssistantConfig { AssistantConfig() }
}
```

---

## 修改 4：`Views/Assistant/CustomizeSheet.swift` — 设置面板加 Gemini Key 输入

```swift
struct CustomizeSheet: View {
    @Environment(AppConfigStore.self) private var store

    var body: some View {
        Form {
            // ── 模型选择
            Section("默认模型") {
                Picker("模型", selection: $store.config.assistant.defaultModel) {
                    // GLM 分组
                    Section("智谱 GLM（中文优化）") {
                        ForEach([AIModel.glm4Flash, .glm4Air, .glm4Plus], id: \.self) { m in
                            HStack {
                                Text(m.displayName)
                                Spacer()
                                if m.isFree {
                                    Text(m.rateLimit)
                                        .font(.caption)
                                        .foregroundStyle(.green)
                                }
                            }
                            .tag(m)
                        }
                    }
                    // Gemini 分组
                    Section("Google Gemini（综合能力强）") {
                        ForEach([AIModel.gemini20Flash, .gemini20FlashLite, .gemini15Flash], id: \.self) { m in
                            HStack {
                                Text(m.displayName)
                                Spacer()
                                if m.isFree {
                                    Text(m.rateLimit)
                                        .font(.caption)
                                        .foregroundStyle(.green)
                                }
                            }
                            .tag(m)
                        }
                    }
                }
                .pickerStyle(.menu)
            }

            // ── API Keys
            Section {
                // GLM Key
                HStack {
                    Image(systemName: "key.fill")
                        .foregroundStyle(.secondary)
                        .frame(width: 20)
                    SecureField("GLM API Key", text: $store.config.assistant.glmAPIKey)
                        .textFieldStyle(.plain)
                }

                // Gemini Key（新增）
                HStack {
                    Image(systemName: "key.fill")
                        .foregroundStyle(.blue)
                        .frame(width: 20)
                    SecureField("Gemini API Key", text: $store.config.assistant.geminiAPIKey)
                        .textFieldStyle(.plain)
                }

                // 获取 Key 的链接
                HStack(spacing: 16) {
                    Link(destination: URL(string: "https://open.bigmodel.cn")!) {
                        Label("获取 GLM Key", systemImage: "arrow.up.right")
                            .font(.system(size: 11))
                    }
                    Link(destination: URL(string: "https://aistudio.google.com/apikey")!) {
                        Label("获取 Gemini Key", systemImage: "arrow.up.right")
                            .font(.system(size: 11))
                    }
                }
                .foregroundStyle(.accent)

            } header: {
                Text("API Keys")
            } footer: {
                Text("Keys 仅存储在本地，不会上传")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            // ── System Prompt
            Section("系统提示词") {
                TextEditor(text: $store.config.assistant.systemPrompt)
                    .frame(height: 100)
                    .font(.system(size: 13))
            }
        }
        .formStyle(.grouped)
        .onDisappear { store.save() }
    }
}
```

---

## 修改 5：`Views/Assistant/ChatDetailView.swift` — 底部模型切换器

```swift
// 底部 statusBar 的模型选择器改为：
var modelPicker: some View {
    Menu {
        // Gemini 组
        Section("Google Gemini") {
            ForEach([AIModel.gemini20Flash, .gemini20FlashLite, .gemini15Flash], id: \.self) { m in
                Button {
                    currentModel = m
                } label: {
                    HStack {
                        Text(m.displayName)
                        if currentModel == m {
                            Image(systemName: "checkmark")
                        }
                        Spacer()
                        Text(m.rateLimit)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }

        // GLM 组
        Section("智谱 GLM") {
            ForEach([AIModel.glm4Flash, .glm4Air, .glm4Plus], id: \.self) { m in
                Button {
                    currentModel = m
                } label: {
                    HStack {
                        Text(m.displayName)
                        if currentModel == m {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        }

    } label: {
        HStack(spacing: 5) {
            // 服务商颜色指示点
            Circle()
                .fill(currentModel.provider == .google ? Color.blue : Color.green)
                .frame(width: 5, height: 5)

            Text(currentModel.displayName)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(.secondary)

            Image(systemName: "chevron.up.chevron.down")
                .font(.system(size: 8))
                .foregroundStyle(.quaternary)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 6))
    }
    .menuStyle(.borderlessButton)
    .fixedSize()
}

// sendMessage 里改为传入当前模型
@State private var currentModel: AIModel = AppConfigStore.shared.config.assistant.defaultModel

func sendMessage() {
    // ...
    await GLMService.shared.streamChat(
        messages: messages,
        model: currentModel,   // ← 传入当前选择的模型
        onToken: { ... },
        onComplete: { ... },
        onError: { ... }
    )
}
```

---

## 编译检查清单

- [ ] `AIModel` 枚举编译通过，所有 case 有 displayName
- [ ] `AIProvider` 的 baseURL 两个端点 URL 正确
- [ ] `AssistantConfig` 新增 `geminiAPIKey` 字段，JSON 可正常编解码
- [ ] `CustomizeSheet` 显示两个 Key 输入框，Gemini Key 链接指向 aistudio.google.com
- [ ] 底部模型选择器显示两个分组（Gemini / GLM）
- [ ] 蓝色指示点 = Gemini，绿色指示点 = GLM
- [ ] 未填 Key 时发送消息提示「请先填写 API Key」
- [ ] 切换模型后下一条消息使用新模型
- [ ] macOS 和 iOS 两个 Target 均编译通过
