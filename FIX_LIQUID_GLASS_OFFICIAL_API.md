# 视觉重写：使用官方 .glassEffect() API
# 基于 Apple WWDC 2025 Session 219/323 + 官方文档
# 适用环境：Xcode 26.3 + macOS Tahoe 26.2 ✅

---

## 重要前提：官方设计原则（必须遵守）

在修改任何代码前，Claude Code 必须理解以下规则，这是 Apple 官方在 WWDC 2025 明确规定的：

### ✅ 正确用法
- `.glassEffect()` 只用于**导航层、控件、浮动元素**（工具栏按钮、标签、徽章）
- 多个玻璃元素放在同一个 `GlassEffectContainer` 里
- `.tint()` 只用于传达语义意义（危险操作用红色），不用于纯装饰
- 内容文字不加玻璃背景，内容直接放在渐变背景上

### ❌ 错误用法（会导致渲染异常）
- 玻璃叠加在玻璃上（glass on glass）—— 系统无法对玻璃背后的玻璃进行采样
- 把整个内容卡片都加 `.glassEffect()`
- 没有 `GlassEffectContainer` 包裹就并排多个 `.glassEffect()` 元素
- 用 `.glassEffect()` 代替内容背景

---

## 第一步：修改部署目标

在 Xcode → Project → KaoyanKB → Deployment Info，将 macOS 最低版本设为：
```
macOS 26.0
```

---

## 第二步：重写背景系统

### `MeshGradientBackground.swift`（新建文件）

```swift
import SwiftUI

struct MeshGradientBackground: View {
    var body: some View {
        ZStack {
            // 深色底层
            Color(red: 0.04, green: 0.04, blue: 0.10)
                .ignoresSafeArea()
            
            // MeshGradient 彩色光晕层（macOS Tahoe 原生支持）
            MeshGradient(
                width: 3, height: 3,
                points: [
                    .init(0,   0),   .init(0.5, 0),   .init(1,   0),
                    .init(0,   0.5), .init(0.5, 0.5), .init(1,   0.5),
                    .init(0,   1),   .init(0.5, 1),   .init(1,   1)
                ],
                colors: [
                    Color(red: 0.12, green: 0.06, blue: 0.28),  // 左上：深紫
                    Color(red: 0.06, green: 0.08, blue: 0.22),  // 上中：深蓝紫
                    Color(red: 0.04, green: 0.10, blue: 0.26),  // 右上：深蓝
                    Color(red: 0.10, green: 0.06, blue: 0.24),  // 左中：紫
                    Color(red: 0.06, green: 0.08, blue: 0.18),  // 中心：深蓝
                    Color(red: 0.04, green: 0.12, blue: 0.22),  // 右中：蓝
                    Color(red: 0.06, green: 0.05, blue: 0.16),  // 左下：深
                    Color(red: 0.05, green: 0.09, blue: 0.18),  // 下中
                    Color(red: 0.08, green: 0.06, blue: 0.20),  // 右下：蓝紫
                ]
            )
            .ignoresSafeArea()
            .opacity(0.9)
        }
    }
}
```

---

## 第三步：重写侧边栏（.glassEffect 正确用法）

侧边栏整体用 `.ultraThinMaterial`，选中状态的高亮标记用 `.glassEffect()`。

```swift
// SidebarView.swift 整体背景
.background(.ultraThinMaterial)  // 侧边栏用系统材质，自动透出背后光晕

// SidebarItem 选中态 —— 用 glassEffect 做高亮标记
struct SidebarItem: View {
    let page: AppPage
    let isSelected: Bool
    let action: () -> Void
    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: page.icon)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(isSelected ? page.accentColor : .secondary)
                    .frame(width: 18)

                Text(page.title)
                    .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                    .foregroundStyle(isSelected ? .primary : .secondary)

                Spacer()

                if page == .assistant {
                    Text("GLM")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(.green)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        // ✅ glassEffect 用于小标签控件
                        .glassEffect(.regular.tint(.green), in: .capsule)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background {
                if isSelected {
                    // ✅ 选中高亮用轻薄 glassEffect
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(page.accentColor.opacity(0.15))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .strokeBorder(page.accentColor.opacity(0.3), lineWidth: 0.6)
                        )
                } else if isHovered {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(.white.opacity(0.05))
                }
            }
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: isHovered)
        .animation(.spring(response: 0.3), value: isSelected)
    }
}
```

---

## 第四步：内容页面的正确层次结构

根据 Apple 官方设计原则：**内容在下，玻璃控件浮在上方**。

```swift
// ContentView.swift 的 detail 区域结构
ZStack {
    // Layer 1：背景（渐变光晕）
    MeshGradientBackground()
        .ignoresSafeArea()

    // Layer 2：内容（不加 glassEffect，直接用文字和分隔线）
    ScrollView {
        VStack(spacing: 24) {
            // 页面标题 —— 直接放在背景上，不套卡片
            pageHeader

            // 统计数字区
            statsRow

            // 内容列表
            contentSection
        }
        .padding(32)
    }

    // Layer 3：浮动工具栏/控件（可以加 glassEffect）
    // 例如搜索框、浮动按钮等
}
```

---

## 第五步：重写首页

### HomeView.swift

```swift
import SwiftUI

struct HomeView: View {
    @State private var daysLeft = 0
    let examDate = Calendar.current.date(
        from: DateComponents(year: 2026, month: 12, day: 20))!

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {

                // ── 页面标题（直接在背景上，无卡片）
                VStack(alignment: .leading, spacing: 6) {
                    Text("考研知识库")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.white)

                    Text("华东师范大学 · 计算机技术专硕 (085404)")
                        .font(.system(size: 14))
                        .foregroundStyle(.white.opacity(0.5))
                }

                // ── 倒计时（大数字，用 .regularMaterial 衬底）
                countdownSection

                // ── 统计三格
                statsGrid

                // ── 今日待办
                todayTodos
            }
            .padding(36)
        }
    }

    // 倒计时区块
    var countdownSection: some View {
        VStack(spacing: 6) {
            Text("距离考研还有")
                .font(.system(size: 13))
                .foregroundStyle(.white.opacity(0.45))

            Text("\(daysLeft)")
                .font(.system(size: 88, weight: .black, design: .monospaced))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.white, Color(red: 1, green: 0.45, blue: 0.45)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .shadow(color: Color(red: 1, green: 0.3, blue: 0.3).opacity(0.5), radius: 24)
                .contentTransition(.numericText())

            Text("天")
                .font(.system(size: 18))
                .foregroundStyle(.white.opacity(0.5))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 44)
        // ✅ .regularMaterial 作为衬底，透出背后的渐变光晕
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(
                    LinearGradient(
                        colors: [.white.opacity(0.2), .white.opacity(0.04)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 0.7
                )
        }
        .onAppear { updateCountdown() }
    }

    // 统计三格
    var statsGrid: some View {
        HStack(spacing: 12) {
            StatsCard(icon: "note.text",      value: 0, label: "笔记总数",  color: .accent)
            StatsCard(icon: "checkmark.circle", value: 0, label: "待办事项", color: .accentGreen)
            StatsCard(icon: "exclamationmark.triangle", value: 0, label: "错题本", color: .accentGold)
        }
    }

    // 今日待办
    var todayTodos: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("今日从这里开始")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.white.opacity(0.4))
                .tracking(1.5)
                .textCase(.uppercase)

            VStack(spacing: 2) {
                ForEach(KBData.defaultTodos, id: \.self) { todo in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(.white.opacity(0.15))
                            .frame(width: 6, height: 6)
                        Text(todo)
                            .font(.system(size: 14))
                            .foregroundStyle(.white.opacity(0.7))
                        Spacer()
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
                    .background {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                            .fill(.white.opacity(0.04))
                    }
                }
            }
        }
    }

    func updateCountdown() {
        withAnimation(.easeOut) {
            daysLeft = max(0,
                Calendar.current.dateComponents([.day], from: Date(), to: examDate).day ?? 0)
        }
    }
}

// 统计卡片（.regularMaterial 衬底）
struct StatsCard: View {
    let icon: String
    let value: Int
    let label: String
    let color: Color
    @State private var isHovered = false

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundStyle(color)
                .shadow(color: color.opacity(isHovered ? 0.9 : 0.5), radius: isHovered ? 10 : 5)

            Text("\(value)")
                .font(.system(size: 28, weight: .bold, design: .monospaced))
                .foregroundStyle(.white)
                .contentTransition(.numericText())

            Text(label)
                .font(.system(size: 12))
                .foregroundStyle(.white.opacity(0.4))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 26)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(color.opacity(isHovered ? 0.08 : 0.04))
        }
        .overlay {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(color.opacity(isHovered ? 0.3 : 0.12), lineWidth: 0.7)
        }
        .shadow(color: color.opacity(isHovered ? 0.2 : 0.06), radius: isHovered ? 20 : 8, y: 4)
        .scaleEffect(isHovered ? 1.02 : 1.0)
        .onHover { isHovered = $0 }
        .animation(.spring(response: 0.35, dampingFraction: 0.75), value: isHovered)
    }
}
```

---

## 第六步：搜索框和工具栏按钮用 .glassEffect()

这是 `.glassEffect()` 最正确的使用场景——浮动在内容上方的控件。

```swift
// 搜索框（浮动在内容上方）
HStack {
    Image(systemName: "magnifyingglass")
        .foregroundStyle(.secondary)
    TextField("搜索知识库…", text: $searchText)
        .textFieldStyle(.plain)
}
.padding(.horizontal, 14)
.padding(.vertical, 9)
// ✅ 正确：搜索框是导航/工具层控件
.glassEffect(.regular, in: RoundedRectangle(cornerRadius: 20, style: .continuous))

// 工具栏按钮组（多个按钮用 GlassEffectContainer 包裹）
GlassEffectContainer(spacing: 8) {
    HStack(spacing: 0) {
        Button("按名称") { sortByDate = false }
            .glassEffect(.regular.interactive())
            .glassEffectID("sortName", in: namespace)

        Button("按时间") { sortByDate = true }
            .glassEffect(.regular.interactive())
            .glassEffectID("sortDate", in: namespace)
    }
}

// 新建按钮（单个浮动按钮）
Button(action: newChat) {
    Image(systemName: "plus")
        .font(.system(size: 15, weight: .semibold))
        .frame(width: 32, height: 32)
}
// ✅ 正确：单个控件用 glassEffect
.glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 10))
```

---

## 第七步：AI 助手快捷问题按钮

```swift
// 快捷问题按钮组 —— 用 GlassEffectContainer
GlassEffectContainer(spacing: 10) {
    LazyVGrid(columns: [.init(.flexible()), .init(.flexible()), .init(.flexible())], spacing: 10) {
        ForEach(quickPrompts, id: \.0) { prompt in
            Button(action: { sendQuick(prompt.1) }) {
                Text(prompt.0)
                    .font(.system(size: 13))
                    .foregroundStyle(.white.opacity(0.85))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity)
            }
            // ✅ 每个按钮单独 glassEffect，被 Container 协调
            .glassEffect(.regular.interactive(),
                         in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            .glassEffectID(prompt.0, in: namespace)
        }
    }
    .padding(.horizontal, 40)
}
```

---

## 第八步：发送按钮

```swift
Button(action: sendMessage) {
    Image(systemName: isLoading ? "stop.fill" : "arrow.up")
        .font(.system(size: 13, weight: .semibold))
        .frame(width: 36, height: 36)
}
// ✅ 操作按钮用 glassProminent 表示主要操作
.buttonStyle(.glassProminent)
.buttonBorderShape(.roundedRectangle(radius: 10))
.disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading)
```

---

## 第九步：页面标题 Label（科目页面的标识）

```swift
// 科目标签（如"数学二"、"408"）
Text(subject.title)
    .font(.system(size: 11, weight: .bold))
    .foregroundStyle(subject.accentColor)
    .padding(.horizontal, 10)
    .padding(.vertical, 4)
    // ✅ 小标识 label 用 glassEffect + tint
    .glassEffect(.regular.tint(subject.accentColor), in: .capsule)
```

---

## 完整规则速查表

| 元素 | 用法 | 原因 |
|------|------|------|
| 内容卡片（文章、信息块） | `.regularMaterial` 衬底 | 内容层不用 glassEffect |
| 搜索框 | `.glassEffect(.regular, in: .capsule/.rect)` | 导航/工具层控件 |
| 工具栏按钮组 | `GlassEffectContainer { Button.glassEffect() }` | 多个 glass 必须用 Container |
| 主要操作按钮（发送） | `.buttonStyle(.glassProminent)` | 系统内置突出样式 |
| 次要按钮 | `.buttonStyle(.glass)` | 系统内置普通样式 |
| 小标签/徽章 | `.glassEffect(.regular.tint(color), in: .capsule)` | 导航层语义标识 |
| 倒计时/统计卡片 | `.background(.regularMaterial, in: RoundedRectangle(...))` | 内容层衬底 |
| 侧边栏整体 | `.background(.ultraThinMaterial)` | 系统侧边栏材质 |
| 背景 | `MeshGradient` + `Color` | 底层内容，无 glass |

---

## 关键注意事项

1. `.glassEffect()` 必须作为**最后一个修饰符**添加，在 padding 之后
2. `GlassEffectContainer` 内的元素靠得越近越会融合，`spacing` 参数控制融合距离（单位：pt）
3. **不要在 `GlassEffectContainer` 里放 `Menu`**（iOS 26.1 已知 bug，macOS 同样适用）
4. `.glassEffect(.clear)` 用于需要暗色遮罩的场景（照片编辑器等），普通界面用 `.regular`
5. 文字在 `glassEffect` 内会自动获得 vibrant 颜色，不需要手动设置对比度

---

*文档依据：WWDC 2025 Session 219 "Meet Liquid Glass" + Session 323 "Build a SwiftUI app with the new design"*
*适用版本：Xcode 26.3 · macOS Tahoe 26.2 ✅*
