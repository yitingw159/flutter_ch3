# 3.2 按钮

## 项目简介

复现《Flutter实战》第三章 3.2 节「按钮」的全部内容，涵盖 Material 组件库中的各类按钮组件及其正常/禁用状态展示。

## 功能演示

### 3.2.1 ElevatedButton 漂浮按钮

**功能说明**：Material Design 中的"漂浮"按钮，带有阴影效果，点击时有抬升动画，常用于重要的、需要强调的操作。

**关键属性**：
- `onPressed`: 点击回调，设为 null 时按钮禁用
- `child`: 按钮内容（通常是 Text 或 Icon）
- `style`: 自定义按钮样式（颜色、形状、阴影等）

**运行效果**：
![3.2.1](images/3_2_1.png)

**核心代码**：
![3.2.1代码](images/321.png)

---

### 3.2.2 TextButton 文本按钮

**功能说明**：纯文本按钮，没有背景色和边框，点击时有文字高亮效果，常用于次要操作或链接。

**关键属性**：
- `onPressed`: 点击回调，设为 null 时按钮禁用
- `child`: 按钮内容（通常是 Text）
- `style`: 自定义文字样式（颜色、字体等）

**运行效果**：
![3.2.2](images/3_2_2.png)

**核心代码**：
![3.2.2代码](images/322.png)

---

### 3.2.3 OutlinedButton 边框按钮

**功能说明**：边框按钮，有边框但没有背景色，边框颜色默认为主题色，常用于不太重要但需要清晰边界的操作。

**关键属性**：
- `onPressed`: 点击回调，设为 null 时按钮禁用
- `child`: 按钮内容（通常是 Text）
- `style`: 自定义样式（边框颜色、圆角等）

**运行效果**：
![3.2.3](images/3_2_3.png)

**核心代码**：
![3.2.3代码](images/323.png)

---

### 3.2.4 IconButton 图标按钮

**功能说明**：纯图标按钮，只显示图标不显示文字，通常是圆形的触摸区域，常用于工具栏、操作栏等空间有限的位置。

**关键属性**：
- `onPressed`: 点击回调，设为 null 时按钮禁用
- `icon`: 要显示的图标（Icon 组件）
- `tooltip`: 悬浮时显示的提示文字

**运行效果**：
![3.2.4](images/3_2_4.png)

**核心代码**：
![3.2.4代码](images/324.png)

---

### 3.2.5 带图标按钮

**功能说明**：同时显示图标和文字的按钮，Material Design 中的按钮都支持通过 `.icon()` 静态方法创建，图标在左，文字在右。

**支持类型**：
- `ElevatedButton.icon` - 漂浮按钮带图标
- `OutlinedButton.icon` - 边框按钮带图标
- `TextButton.icon` - 文本按钮带图标

**运行效果**：
![3.2.5](images/3_2_5.png)

**核心代码**：
![3.2.5代码](images/325.png)

---

## 文件说明

- main.dart：首页导航
- sec3_2_1_elevated.dart：ElevatedButton 漂浮按钮（带阴影和背景色）
- sec3_2_2_textbutton.dart：TextButton 扁平文本按钮
- sec3_2_3_outlined.dart：OutlinedButton 边框按钮
- sec3_2_4_iconbutton.dart：IconButton 纯图标按钮（含 tooltip）
- sec3_2_5_icon_labeled.dart：带图标按钮（ElevatedButton.icon / OutlinedButton.icon / TextButton.icon）

## 运行方式

```bash
flutter run
```

## 技术要点

1. **按钮状态**：所有按钮通过 `onPressed` 参数控制状态，`null` 表示禁用
2. **样式定制**：通过 `style` 参数自定义按钮外观
3. **图标按钮**：IconButton 默认是圆形触摸区域，支持 tooltip 提示
4. **带图标按钮**：使用 `.icon()` 方法创建，自动处理图标和文字间距
