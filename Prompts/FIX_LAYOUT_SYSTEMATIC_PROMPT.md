# 系统性排版修复
# 基于 Apple 官方文档和社区最佳实践
# 解决 Claude Code 反复出现的遮挡和错乱问题
# Claude Code 执行指令 — 请完整阅读再动手

---

## 问题根因（必须理解）

### 问题 1：toolbar 高度被当作内容区域偏移
macOS SwiftUI 有一个已知行为：`NavigationSplitView` 的 detail 列
会把 toolbar 高度计入安全区域，导致内容上方出现莫名空白，
或内容被 toolbar 遮住。

**官方修复：在 detail 内容的最外层加 `.ignoresSafeArea(.all)`**

### 问题 2：三栏布局列之间互相覆盖
`NavigationSplitView` 默认样式在 macOS 上
sidebar 会以 overlay 方式滑出，遮住 content/detail 列。

**官方修复：加 `.navigationSplitViewStyle(.balanced)`**
balanced 模式下各列并排显示，不会互相覆盖。

### 问题 3：自定义 toolbar 和系统 toolbar 重叠
在 detail 视图里自己写的 HStack 工具栏，
会和 NavigationSplitView 自动生成的系统 toolbar 叠在一起。

**官方修复：统一用 `.toolbar { ToolbarItem(...) }` 声明，
不要在 body 里手写工具栏 HStack**

### 问题 4：sheet / popover 遮住整个主界面
`.sheet` 挂载位置错误会导致 sheet 覆盖整个窗口。
必须挂在触发它的具体视图上，不能挂在 NavigationSplitView 最外层。

---

## 修复规则 — 写给 Claude Code 的强制约定

以下规则适用于本项目**所有现在和未来的视图**，
Claude Code 必须严格遵守，不得例外：

---

### 规则 1：NavigationSplitView 标准写法

```swift
// ✅ 正确：加 balanced 样式防列覆盖
NavigationSplitView(columnVisibility: $columnVisibility) {
    SidebarView()
        .navigationSplitViewColumnWidth(min: 180, ideal: 200, max: 240)
} detail: {
    DetailView()
        .ignoresSafeArea(.all)   // ← 必须加，防 toolbar 高度错位
}
.navigationSplitViewStyle(.balanced)   // ← 必须加

// ❌ 错误：缺少 balanced 和 ignoresSafeArea
NavigationSplitView {
    SidebarView()
} detail: {
    DetailView()
}
```

---

### 规则 2：三栏布局（笔记本等页面）

```swift
// ✅ 正确
NavigationSplitView(columnVisibility: $columnVisibility) {
    LeftPanel()
        .navigationSplitViewColumnWidth(min: 200, ideal: 230, max: 270)
} content: {
    MiddlePanel()
        .navigationSplitViewColumnWidth(min: 220, ideal: 260, max: 320)
        .ignoresSafeArea(.all)
} detail: {
    DetailPanel()
        .ignoresSafeArea(.all)
}
.navigationSplitViewStyle(.balanced)

// ❌ 错误：三栏不加 balanced，content 列会被覆盖
```

---

### 规则 3：Toolbar 只用系统 API，不手写 HStack

```swift
// ✅ 正确：用 .toolbar 修饰符
struct NotesView: View {
    var body: some View {
        content
            .toolbar {
                ToolbarItemGroup(placement: .primaryAction) {
                    Button { } label: { Image(systemName: "plus") }
                    Button { } label: { Image(systemName: "magnifyingglass") }
                }
                ToolbarItemGroup(placement: .secondaryAction) {
                    // 格式按钮等
                }
            }
    }
}

// ❌ 错误：在 VStack 顶部手写工具栏 HStack
VStack {
    HStack {  // ← 这会和系统 toolbar 叠加
        Button(...) { }
        Spacer()
        Button(...) { }
    }
    .padding()
    content
}
```

特别说明：富文本格式工具栏（粗体/斜体/颜色等）
因为按钮太多放不进系统 toolbar，可以例外保留 HStack，
但必须放在 `NavigationSplitView` **里面** detail 列的顶部，
且加 `.frame(maxWidth: .infinity)` 和 `.background(.bar)` 让它贴合。

---

### 规则 4：Sheet 挂载位置

```swift
// ✅ 正确：挂在触发它的 Button 所在的视图上
struct TodoListView: View {
    @State private var showingAdd = false
    
    var body: some View {
        List { ... }
            .sheet(isPresented: $showingAdd) {
                AddTodoSheet()
                    .frame(width: 420, height: 560)
            }
    }
}

// ❌ 错误：挂在 NavigationSplitView 最外层
NavigationSplitView { ... } detail: { ... }
    .sheet(isPresented: $showingAdd) { ... }  // 会覆盖整个窗口
```

---

### 规则 5：内容不要用固定 frame，用 maxWidth/maxHeight

```swift
// ✅ 正确：自适应
VStack { ... }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

// ❌ 错误：写死尺寸导致在不同窗口大小下遮挡
VStack { ... }
    .frame(width: 800, height: 600)
```

---

### 规则 6：ScrollView 内容不要超出边界

```swift
// ✅ 正确：ScrollView 内的 VStack 加底部 padding 防止被 floating bar 遮住
ScrollView {
    VStack { ... }
        .padding(.bottom, 80)  // 为番茄钟浮动条留空间
}

// ❌ 错误：内容直接顶到底部，被浮动 overlay 遮住
ScrollView {
    VStack { ... }
}
```

---

### 规则 7：Overlay 浮动组件的正确写法

```swift
// ✅ 正确：ZStack + .frame(maxHeight: .infinity) 让 overlay 贴底部
ZStack(alignment: .bottom) {
    ScrollView { mainContent }
    
    if showFloating {
        FloatingBar()
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
            .transition(.move(edge: .bottom).combined(with: .opacity))
    }
}

// ❌ 错误：用绝对定位或直接 overlay 在外层
NavigationSplitView { ... }
    .overlay(alignment: .bottom) {
        FloatingBar()  // 位置不受内容区约束，可能遮住 toolbar
    }
```

---

### 规则 8：窗口级别的 toolbar 样式

在 `KaoyanKBApp.swift` 的 `WindowGroup` 上：

```swift
WindowGroup {
    ContentView()
}
.windowStyle(.titleBar)
.windowToolbarStyle(.unified(showsTitle: true))  // 统一 toolbar，标题和按钮在同一行
```

不要用 `.hiddenTitleBar`，这会导致系统 toolbar 和自定义内容重叠。

---

## 立即执行：修复现有所有页面

请按以下步骤修复已有页面（不要跳过任何一步）：

### Step 1：ContentView.swift

在 `NavigationSplitView` 上加 `.navigationSplitViewStyle(.balanced)`。
`detail` 列内容加 `.ignoresSafeArea(.all)`。

### Step 2：NotesView.swift（笔记本）

`NavigationSplitView` 加 `.navigationSplitViewStyle(.balanced)`。
格式工具栏 `FormatToolbar` 保留为 HStack，但确保它在 detail 列**内部**顶部，
不在 NavigationSplitView 外面。

### Step 3：TodoView.swift（待办事项）

确认 `.sheet(isPresented: $showingAdd)` 挂在 `todoListArea` 视图上，
不挂在最外层 `NavigationSplitView`。
`NavigationSplitView` 加 `.navigationSplitViewStyle(.balanced)`。

### Step 4：WrongAnswerView.swift（错题本）

同上，加 `.navigationSplitViewStyle(.balanced)` 和 `.ignoresSafeArea(.all)`。

### Step 5：所有用了 ZStack + overlay 的页面

检查 `DailyLogView`、`AssistantView` 等，
确保 floating 组件在 ZStack 内，不在外层。

### Step 6：KaoyanKBApp.swift

```swift
// 确认窗口配置如下：
WindowGroup {
    ContentView()
}
.windowStyle(.titleBar)
.windowToolbarStyle(.unified(showsTitle: true))
// 删掉任何 .preferredColorScheme(.dark) （之前已修，确认没有回退）
```

---

## 验证清单

修复完成后，逐一检查：

- [ ] 主窗口调整大小时，三列（侧边栏/内容/详情）始终并排，不互相覆盖
- [ ] 笔记本：格式工具栏在编辑区顶部，不和系统 toolbar 重叠
- [ ] 待办事项：添加 sheet 只覆盖部分界面，不覆盖整个窗口
- [ ] 每日打卡：近7天图表不被浮动组件遮住
- [ ] 调整窗口到最小尺寸（800×600）时，没有内容被截断或遮挡
- [ ] 切换深色/浅色模式时，所有页面文字颜色正确（无白字白底）
- [ ] 侧边栏收起/展开按钮（左上角）正常工作

---

*参考：Apple Developer Forums thread/746611, useyourloaf.com SwiftUI Split View Configuration,*
*eon.codes NavigationSplitView in SwiftUI, WWDC22 SwiftUI cookbook for navigation*
