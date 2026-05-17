# 3.3 图片及 Icon

## 项目简介

复现《Flutter实战》第三章 3.3 节「图片及Icon」的全部内容，涵盖图片加载方式、BoxFit 缩放模式、颜色混合、平铺重复、Material 图标及自定义字体图标配置。

## 文件说明

- main.dart：首页导航
- sec3_3_1_image_load.dart：Image.asset 本地图片加载与尺寸设置
- sec3_3_2_boxfit.dart：7 种 BoxFit 缩放模式对比（fill/contain/cover/fitWidth/fitHeight/scaleDown/none）
- sec3_3_3_color_blend.dart：color + colorBlendMode 颜色混合效果
- sec3_3_4_repeat.dart：ImageRepeat 平铺重复（noRepeat/repeatX/repeatY/repeat）
- sec3_3_5_icon_material.dart：Material 图标的两种使用方式
- sec3_3_6_icon_custom.dart：自定义字体图标完整配置流程

## 运行方式

flutter run

## 注意事项

所有图片均从本地 asset 加载，已声明于 pubspec.yaml，无网络依赖。

## 实验结果

### 3.3.1 Image 加载图片
![3.3.1](images/3_3_1.png)

### 3.3.2 BoxFit 缩放模式
![3.3.2](images/3_3_2.png)

### 3.3.3 颜色混合
![3.3.3](images/3_3_3.png)

### 3.3.4 平铺重复
![3.3.4](images/3_3_4.png)

### 3.3.5 Material 图标
![3.3.5](images/3_3_5.png)

### 3.3.6 自定义字体图标
![3.3.6](images/3_3_6.png)