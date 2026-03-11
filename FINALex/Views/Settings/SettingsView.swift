//
//  SettingsView.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("apiKey") private var apiKey = ""
    @AppStorage("apiEndpoint") private var apiEndpoint = "https://api.anthropic.com"
    @AppStorage("modelName") private var modelName = "claude-3-5-sonnet-20241022"
    @AppStorage("enableNotifications") private var enableNotifications = true
    @AppStorage("studyGoalHours") private var studyGoalHours = 8.0

    @Environment(\.colorScheme) var colorScheme

    @State private var isTesting = false
    @State private var testResult: String?
    @State private var testSuccess: Bool = false

    private let chatService = ChatService()

    var body: some View {
        Form {
            Section("AI 助手设置") {
                SecureField("API Key", text: $apiKey)
                    .textFieldStyle(.roundedBorder)
                TextField("API 端点", text: $apiEndpoint)
                    .textFieldStyle(.roundedBorder)

                // 模型选择
                VStack(alignment: .leading, spacing: 8) {
                    Text("模型")
                        .font(.headline)

                    TextField("模型名称", text: $modelName)
                        .textFieldStyle(.roundedBorder)
                        .font(.system(size: 13, design: .monospaced))

                    Text("例如：claude-3-5-sonnet-20241022, gpt-4-turbo-preview, glm-4-plus")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // 快速配置按钮
                VStack(alignment: .leading, spacing: 8) {
                    Text("快速配置")
                        .font(.headline)

                    HStack(spacing: 12) {
                        Button("Claude (Anthropic)") {
                            apiEndpoint = "https://api.anthropic.com/v1/messages"
                            modelName = "claude-3-5-sonnet-20241022"
                        }
                        .buttonStyle(.bordered)

                        Button("智谱 AI") {
                            apiEndpoint = "https://open.bigmodel.cn/api/paas/v4/chat/completions"
                            modelName = "glm-4-plus"
                        }
                        .buttonStyle(.bordered)

                        Button("OpenAI") {
                            apiEndpoint = "https://api.openai.com/v1/chat/completions"
                            modelName = "gpt-4-turbo-preview"
                        }
                        .buttonStyle(.bordered)

                        Button("DeepSeek") {
                            apiEndpoint = "https://api.deepseek.com/v1/chat/completions"
                            modelName = "deepseek-chat"
                        }
                        .buttonStyle(.bordered)
                    }
                }

                // 测试连接按钮
                HStack {
                    Button(action: testConnection) {
                        HStack {
                            if isTesting {
                                ProgressView()
                                    .scaleEffect(0.8)
                                    .frame(width: 16, height: 16)
                            } else {
                                Image(systemName: "network")
                            }
                            Text(isTesting ? "测试中..." : "测试连接")
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(isTesting || apiKey.isEmpty || apiEndpoint.isEmpty)

                    if let result = testResult {
                        HStack(spacing: 6) {
                            Image(systemName: testSuccess ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundColor(testSuccess ? .green : .red)
                            Text(result)
                                .font(.caption)
                        }
                        .foregroundColor(testSuccess ? .green : .red)
                    }
                }

                Text("配置 AI API 以使用助手功能。支持 Claude、OpenAI、智谱 AI、DeepSeek 等兼容接口。")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Section("学习目标") {
                HStack {
                    Text("每日学习目标")
                        .foregroundColor(colorScheme == .dark ? .white : .black)
                    Spacer()
                    Text("\(Int(studyGoalHours)) 小时")
                        .foregroundColor(.secondary)
                }
                Slider(value: $studyGoalHours, in: 1...12, step: 1)
            }

            Section("通知设置") {
                Toggle("启用通知提醒", isOn: $enableNotifications)
                    .foregroundColor(colorScheme == .dark ? .white : .black)
                Text("开启后将在学习计划时间提醒您")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Section("内容自定义") {
                NavigationLink(destination: CustomizeView()) {
                    Label("自定义 App 内容", systemImage: "slider.horizontal.3")
                        .foregroundColor(colorScheme == .dark ? .white : .black)
                }
                Text("编辑院校信息、时间线、快捷提问等所有静态内容")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Section("关于") {
                HStack {
                    Text("版本")
                        .foregroundColor(colorScheme == .dark ? .white : .black)
                    Spacer()
                    Text("1.0.0")
                        .foregroundColor(.secondary)
                }
                HStack {
                    Text("目标院校")
                        .foregroundColor(colorScheme == .dark ? .white : .black)
                    Spacer()
                    Text("华东师范大学")
                        .foregroundColor(.secondary)
                }
                HStack {
                    Text("考试时间")
                        .foregroundColor(colorScheme == .dark ? .white : .black)
                    Spacer()
                    Text("2026年12月")
                        .foregroundColor(.secondary)
                }
            }

            Section {
                Button("清除所有数据") {
                    // TODO: 实现清除数据功能
                }
                .foregroundColor(.red)
            }
        }
        .formStyle(.grouped)
        .navigationTitle("设置")
        .frame(minWidth: 600, minHeight: 400)
    }

    func testConnection() {
        isTesting = true
        testResult = nil

        Task {
            do {
                // 创建测试会话
                let testSession = ChatSession(title: "测试")
                let testMessage = ChatMessage(content: "你好", role: "user", session: testSession)
                testSession.messages = [testMessage]

                // 发送测试请求
                _ = try await chatService.sendMessage("你好", session: testSession, apiKey: apiKey, apiEndpoint: apiEndpoint, modelName: modelName)

                await MainActor.run {
                    isTesting = false
                    testSuccess = true
                    testResult = "连接成功！"
                }
            } catch {
                await MainActor.run {
                    isTesting = false
                    testSuccess = false
                    if let chatError = error as? ChatError {
                        testResult = chatError.errorDescription ?? "连接失败"
                    } else {
                        testResult = "连接失败: \(error.localizedDescription)"
                    }
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
