# 3.3 图片及 Icon

## 项目简介

复现《Flutter实战》第三章 3.3 节「图片及Icon」的全部内容，涵盖图片加载方式、BoxFit 缩放模式、颜色混合、平铺重复、Material 图标及自定义字体图标配置。

## 功能演示

### 3.3.1 Image 加载图片

**功能说明**：演示如何从本地资源加载图片，支持 AssetImage 和 Image.asset 两种方式，以及宽高尺寸设置。

**加载方式**：
- `AssetImage`: 显式创建图片资源对象
- `Image.asset`: 快捷方法，内部封装了 AssetImage

**运行效果**：
![3.3.1](images/3_3_1.png)

**核心代码**：
![3.3.1代码](images/331.png)

---

### 3.3.2 BoxFit 缩放模式

**功能说明**：展示 7 种不同的图片缩放模式，用于控制图片在容器中的显示方式。

**7种模式**：
- `fill`: 拉伸填满容器，不保持比例
- `contain`: 保持比例，完全包含在容器内
- `cover`: 保持比例，覆盖整个容器
- `fitWidth`: 宽度适配，高度按比例缩放
- `fitHeight`: 高度适配，宽度按比例缩放
- `none`: 不缩放，超出部分裁剪
- `scaleDown`: 仅缩小不放大

**运行效果**：
![3.3.2](images/3_3_2.png)

**核心代码**：
![3.3.2代码](images/332.png)

---

### 3.3.3 颜色混合

**功能说明**：演示如何通过 `color` 和 `colorBlendMode` 属性为图片添加颜色混合效果。

**常用混合模式**：
- `difference`: 差值模式，与颜色反相
- `multiply`: 正片叠底，颜色加深
- `screen`: 滤色模式，颜色变亮
- `overlay`: 叠加模式，增强对比度

**运行效果**：
![3.3.3](images/3_3_3.png)

**核心代码**：
![3.3.3代码](images/333.png)

---

### 3.3.4 平铺重复

**功能说明**：展示图片的平铺重复模式，用于创建背景纹理等效果。

**重复模式**：
- `noRepeat`: 不重复，只显示一次
- `repeatX`: 水平方向重复
- `repeatY`: 垂直方向重复
- `repeat`: 双向重复

**运行效果**：
![3.3.4](images/3_3_4.png)

**核心代码**：
![3.3.4代码](images/334.png)

---

### 3.3.5 Material 图标

**功能说明**：展示 Material Design 图标的两种使用方式。

**使用方式**：
- 方式一：`Icon(Icons.icon_name)` - 推荐方式
- 方式二：Unicode 码点 + Text + fontFamily

**运行效果**：
![3.3.5](images/3_3_5.png)

**核心代码**：
![3.3.5代码](images/335.png)

---

### 3.3.6 自定义字体图标

**功能说明**：详细展示从 iconfont.cn 下载字体图标并在 Flutter 项目中配置使用的完整流程。

**配置步骤**：
1. 从 iconfont.cn 下载 .ttf 字体文件
2. 将字体文件放入项目 fonts/ 目录
3. 在 pubspec.yaml 中声明字体
4. 通过 IconData 引用图标

**运行效果**：
![3.3.6](images/3_3_6.png)

**核心代码**：
![3.3.6代码](images/336.png)

---

## 文件说明

- main.dart：首页导航
- sec3_3_1_image_load.dart：Image.asset 本地图片加载与尺寸设置
- sec3_3_2_boxfit.dart：7 种 BoxFit 缩放模式对比（fill/contain/cover/fitWidth/fitHeight/scaleDown/none）
- sec3_3_3_color_blend.dart：color + colorBlendMode 颜色混合效果
- sec3_3_4_repeat.dart：ImageRepeat 平铺重复（noRepeat/repeatX/repeatY/repeat）
- sec3_3_5_icon_material.dart：Material 图标的两种使用方式
- sec3_3_6_icon_custom.dart：自定义字体图标完整配置流程

## 运行方式

```bash
flutter run
```

## 注意事项

所有图片均从本地 asset 加载，已声明于 pubspec.yaml，无网络依赖。

## 技术要点

1. **图片加载**：优先使用 `Image.asset()` 快捷方法，简洁高效
2. **缩放模式**：根据需求选择合适的 BoxFit，避免图片拉伸变形
3. **颜色混合**：通过 blendMode 可以创建各种视觉效果
4. **平铺重复**：适合创建背景纹理，注意容器尺寸与图片尺寸的关系
5. **图标使用**：Material 图标无需额外配置即可使用
6. **自定义图标**：需在 pubspec.yaml 中正确声明字体资源
