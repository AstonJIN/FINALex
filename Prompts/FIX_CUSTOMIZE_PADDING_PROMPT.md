# 修复 CustomizeView 左栏和右侧内容留白
# Claude Code 执行指令

---

## 问题根因

1. `NavigationSplitView` sidebar 列默认有 `NSOutlineView` 的内边距
2. `List` 在 macOS 上默认有左侧缩进
3. `Form(.grouped)` 在 macOS 上有固定的水平边距
4. `LabeledContent` 行高和间距偏大

---

## 修复方法

### 修复 1：CustomizeView 的 NavigationSplitView

```swift
NavigationSplitView {
    // 左侧分区列表
    List(selection: $selectedSection) {
        Label("个人信息",   systemImage: "person.fill").tag(0)
        Label("目标院校",   systemImage: "building.columns.fill").tag(1)
        Label("考试科目",   systemImage: "list.bullet.clipboard.fill").tag(2)
        Label("备考时间线", systemImage: "calendar").tag(3)
        Label("AI 助手",   systemImage: "sparkles").tag(4)
        Label("快捷提问",   systemImage: "bolt.fill").tag(5)
    }
    // ↓ 去掉 List 默认的顶部空白
    .listStyle(.sidebar)
    .navigationSplitViewColumnWidth(min: 160, ideal: 180, max: 200)

} detail: {
    // 右侧编辑区
    Group { ... }
    // ↓ 让内容撑满，不留默认 padding
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    .ignoresSafeArea(.all)
}
.navigationSplitViewStyle(.balanced)
// ↓ 关键：去掉 detail 列自动加的内边距
.navigationBarBackButtonHidden(true)
```

### 修复 2：每个 Editor 的 Form 去边距

把所有 Editor 里的 `Form` 改为：

```swift
// ❌ 之前：Form 默认边距很大
Form {
    Section("基本信息") { ... }
}
.formStyle(.grouped)

// ✅ 之后：用 ScrollView + VStack 手动控制
ScrollView {
    VStack(alignment: .leading, spacing: 0) {
        
        // Section 标题
        Text("基本信息")
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(.secondary)
            .tracking(0.5)
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 6)
        
        // 内容卡片
        VStack(spacing: 0) {
            ConfigRow(label: "姓名") {
                TextField("你的名字", text: $config.name)
                    .multilineTextAlignment(.trailing)
            }
            Divider().padding(.leading, 20)
            ConfigRow(label: "当前院校") {
                TextField("例：安徽师范大学", text: $config.currentSchool)
                    .multilineTextAlignment(.trailing)
            }
            Divider().padding(.leading, 20)
            ConfigRow(label: "专业") {
                TextField("例：计算机科学与技术", text: $config.major)
                    .multilineTextAlignment(.trailing)
            }
            Divider().padding(.leading, 20)
            ConfigRow(label: "年级") {
                TextField("例：大三", text: $config.grade)
                    .multilineTextAlignment(.trailing)
            }
        }
        .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal, 20)
        
        Text("考试配置")
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(.secondary)
            .tracking(0.5)
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 6)
        
        VStack(spacing: 0) {
            ConfigRow(label: "考试日期") {
                DatePicker("", selection: $config.examDate, displayedComponents: .date)
                    .labelsHidden()
            }
        }
        .background(.background.secondary, in: RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal, 20)
        
        Spacer(minLength: 20)
    }
}
// ↓ 去掉 ScrollView 默认的内边距
.scrollContentBackground(.hidden)
```

### 修复 3：ConfigRow 组件（统一行样式）

新建一个 `ConfigRow` 组件，替代 `LabeledContent`，完全控制间距：

```swift
struct ConfigRow<Content: View>: View {
    let label: String
    @ViewBuilder let content: () -> Content
    
    var body: some View {
        HStack(spacing: 12) {
            Text(label)
                .font(.system(size: 13))
                .foregroundStyle(.primary)
                .frame(width: 100, alignment: .leading)  // 标签固定宽度对齐
            
            Spacer()
            
            content()
                .font(.system(size: 13))
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        // 最小行高，不要太高
        .frame(minHeight: 36)
    }
}
```

### 修复 4：左侧 List 去掉顶部空白

macOS List 在 sidebar 样式下顶部默认有一段空白，用以下方式去除：

```swift
List(selection: $selectedSection) {
    // 不要在 List 里用 Section，直接放 Label
    Label("个人信息", systemImage: "person.fill").tag(0)
    Label("目标院校", systemImage: "building.columns.fill").tag(1)
    // ...
}
.listStyle(.sidebar)
// ↓ 去掉顶部默认空白
.safeAreaInset(edge: .top, spacing: 0) {
    Color.clear.frame(height: 0)
}
// ↓ 行高紧凑
.environment(\.defaultMinListRowHeight, 32)
```

### 修复 5：底部操作栏不留白

```swift
// bottomBar 直接贴 VStack 底部，不加额外 padding
VStack(spacing: 0) {
    Group { /* 编辑区内容 */ }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    
    Divider()
    
    bottomBar  // 直接 attach，不包 extra padding
}
```

---

## 完整 CustomizeView 结构（修复版骨架）

```swift
struct CustomizeView: View {
    var body: some View {
        NavigationSplitView {
            List(selection: $selectedSection) {
                Label("个人信息",   systemImage: "person.fill").tag(0)
                Label("目标院校",   systemImage: "building.columns.fill").tag(1)
                Label("考试科目",   systemImage: "list.bullet.clipboard.fill").tag(2)
                Label("备考时间线", systemImage: "calendar").tag(3)
                Label("AI 助手",   systemImage: "sparkles").tag(4)
                Label("快捷提问",   systemImage: "bolt.fill").tag(5)
            }
            .listStyle(.sidebar)
            .environment(\.defaultMinListRowHeight, 32)
            .navigationSplitViewColumnWidth(min: 160, ideal: 180, max: 200)
            
        } detail: {
            VStack(spacing: 0) {
                // 编辑区（用 ScrollView 替代 Form）
                switch selectedSection {
                case 0: UserConfigEditor(config: $editingConfig.user)
                case 1: SchoolConfigEditor(config: $editingConfig.school)
                // ...
                default: EmptyView()
                }
                
                Divider()
                bottomBar
            }
            .ignoresSafeArea(.all)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
        .navigationSplitViewStyle(.balanced)
    }
}
```

---

## 检查清单

- [ ] 左侧 List 顶部无多余空白
- [ ] 右侧内容从顶部开始，不留默认 padding
- [ ] ConfigRow 标签和内容左右对齐，行高约 36pt
- [ ] 卡片圆角 10pt，贴近 macOS 系统 Form 风格
- [ ] 底部 bottomBar 紧贴底部，不浮空
- [ ] 窗口缩小时内容正确换行，不超出边界
