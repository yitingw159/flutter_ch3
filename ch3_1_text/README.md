# 3.1 文本及样式

## 项目简介

复现《Flutter实战》第三章 3.1 节「文本及样式」的全部内容，涵盖 Text 组件基础属性、TextStyle 样式设置、TextSpan 富文本、DefaultTextStyle 默认样式继承以及字体配置方法。

## 功能演示

### 3.1.1 Text 基本属性

**功能说明**：演示 Text 组件的核心属性，包括文本对齐方式、最大行数限制、溢出处理和文本缩放因子。这些属性是控制文本显示的基础，掌握它们可以满足大部分文本展示需求。

**关键属性详解**：
- `textAlign`: 文本对齐方式，支持 left（左对齐）、right（右对齐）、center（居中）、justify（两端对齐）四种方式
- `maxLines`: 最大显示行数，超过部分根据 overflow 属性处理
- `overflow`: 溢出处理策略，常用值包括 ellipsis（省略号）、clip（裁剪）、fade（渐隐）
- `textScaleFactor`: 文本缩放比例，会影响用户系统字体大小设置，需谨慎使用

**实际应用场景**：
- 新闻列表摘要显示（设置 maxLines + overflow: ellipsis）
- 多语言界面对齐（textAlign: justify）
- 响应式字体大小（textScaleFactor 配合 MediaQuery）

**运行效果**：
![3.1.1](images/3_1_1.png)

**核心代码**：
![3.1.1代码](images/311.png)

---

### 3.1.2 TextStyle 样式设置

**功能说明**：展示 TextStyle 对文本外观的完整控制能力，包括颜色、字号、行高、字体、背景色和装饰线等属性。TextStyle 是 Flutter 中控制文本样式的核心类。

**关键属性详解**：
- `color`: 文本颜色，支持 Color 类的各种构造方法
- `fontSize`: 字体大小，单位为逻辑像素
- `height`: 行高，是字体大小的倍数，而非绝对像素值
- `fontFamily`: 字体族名称，需先在 pubspec.yaml 中配置
- `background`: 背景色，用于高亮显示文本
- `decoration`: 装饰线，支持 underline（下划线）、lineThrough（删除线）、overline（上划线）

**样式组合技巧**：
- 通过 `fontWeight` 设置字体粗细（bold、normal 等）
- 使用 `fontStyle` 设置斜体（italic、normal）
- 通过 `letterSpacing` 和 `wordSpacing` 调整字间距和词间距

**运行效果**：
![3.1.2](images/3_1_2.png)

**核心代码**：
![3.1.2代码](images/312.png)

---

### 3.1.3 TextSpan 富文本

**功能说明**：演示如何使用 TextSpan 实现同一段落内多种样式的混合显示。TextSpan 本身不是 Widget，需配合 `Text.rich()` 使用，常用于商品价格、强调文字等场景。

**核心概念**：
- TextSpan 可以嵌套，形成富文本树结构
- 每个 TextSpan 都可以拥有独立的样式
- 支持为部分文字添加点击事件（recognizer 属性）

**常见应用场景**：
- 商品价格展示（原价划线 + 现价高亮）
- 协议文本（可点击的链接 + 普通文本）
- 富文本编辑器内容展示

**使用方法**：
```dart
Text.rich(
  TextSpan(
    children: [
      TextSpan(text: "原价: ", style: TextStyle(color: Colors.grey)),
      TextSpan(text: "¥100", style: TextStyle(decoration: TextDecoration.lineThrough)),
      TextSpan(text: " 现价: ", style: TextStyle(color: Colors.grey)),
      TextSpan(text: "¥80", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
    ],
  ),
)
```

**运行效果**：
![3.1.3](images/3_1_3.png)

**核心代码**：
![3.1.3代码](images/313.png)

---

### 3.1.4 DefaultTextStyle 默认样式

**功能说明**：展示 DefaultTextStyle 如何为子树中的所有 Text 组件提供统一的默认样式，以及如何通过 `inherit: false` 覆盖默认样式。

**核心机制**：
- DefaultTextStyle 采用 Widget 树传递方式，子组件自动继承
- 通过 `of(context)` 可以获取当前上下文的默认样式
- 设置 `inherit: false` 可完全脱离默认样式约束

**实际应用**：
- 为整个页面设置统一的字体风格
- 在特定区域应用差异化样式
- 实现主题切换功能

**优先级说明**：
1. Text 组件自身的 style 属性（最高优先级）
2. 最近的 DefaultTextStyle（次高优先级）
3. MaterialApp 的 theme（默认值）

**运行效果**：
![3.1.4](images/3_1_4.png)

**核心代码**：
![3.1.4代码](images/314.png)

---

### 3.1.5 字体配置

**功能说明**：详细展示如何在 Flutter 项目中配置和使用自定义字体，包括 pubspec.yaml 配置和代码中引用。

**完整配置步骤**：
1. **准备字体文件**：将 .ttf 字体文件放入项目目录（通常为 fonts/）
2. **声明字体资源**：在 pubspec.yaml 的 flutter/assets 部分声明字体
3. **引用字体**：在 TextStyle 中通过 fontFamily 属性引用
4. **测试验证**：运行项目确认字体正确显示

**pubspec.yaml 配置示例**：
```yaml
flutter:
  fonts:
    - family: MyCustomFont
      fonts:
        - asset: fonts/MyCustomFont-Regular.ttf
        - asset: fonts/MyCustomFont-Bold.ttf
          weight: 700
```

**注意事项**：
- 字体文件名不能包含中文和特殊字符
- 确保 fontFamily 名称与 pubspec.yaml 中声明的一致
- 支持多种字重和样式的字体文件

**运行效果**：
![3.1.5](images/3_1_5.png)

**核心代码**：
![3.1.5代码](images/315.png)

---

## 文件说明

| 文件 | 章节 | 内容概述 |
|------|------|----------|
| main.dart | 导航页 | 首页列表，点击进入各小节示例 |
| sec3_1_1_text_basic.dart | 3.1.1 | textAlign、maxLines、overflow、textScaleFactor 属性演示 |
| sec3_1_2_textstyle.dart | 3.1.2 | color、fontSize、height、fontFamily、decoration 样式演示 |
| sec3_1_3_textspan.dart | 3.1.3 | TextSpan 富文本组合使用示例 |
| sec3_1_4_default_style.dart | 3.1.4 | 默认样式继承与覆盖演示 |
| sec3_1_5_font_config.dart | 3.1.5 | 自定义字体配置步骤说明 |

## 运行方式

```bash
flutter run
```

运行后首页显示章节列表，点击每个列表项进入对应的示例页面查看效果。

## 技术要点总结

1. **文本对齐**：`TextAlign` 枚举支持 left、right、center、justify 等对齐方式，需根据场景选择
2. **溢出处理**：`TextOverflow` 提供多种策略，ellipsis 是最常用的省略号处理方式
3. **样式继承**：`DefaultTextStyle` 采用 Widget 树传递方式，子组件可选择性继承或覆盖
4. **富文本**：`TextSpan` 支持嵌套，可实现复杂的文本样式组合，配合 `Text.rich()` 使用
5. **字体加载**：自定义字体需在 pubspec.yaml 中正确声明 asset 路径，确保 fontFamily 名称一致

## 常见问题与解决方案

**Q1：设置了 fontFamily 但字体没有生效？**
- A：检查 pubspec.yaml 中字体路径是否正确
- A：确认 fontFamily 名称与配置中的 family 字段一致
- A：执行 `flutter clean` 后重新运行项目

**Q2：textScaleFactor 影响布局？**
- A：使用 `MediaQuery.of(context).textScaleFactor` 获取系统缩放
- A：在需要精确控制的场景设置 `textScaleFactor: 1.0`

**Q3：TextSpan 的点击事件不生效？**
- A：需要为 recognizer 属性赋值（如 TapGestureRecognizer）
- A：记得调用 recognizer.dispose() 防止内存泄漏

**Q4：行高设置不生效？**
- A：TextStyle 的 height 是字体大小的倍数，不是绝对像素值
- A：正确公式：实际行高 = fontSize × height
