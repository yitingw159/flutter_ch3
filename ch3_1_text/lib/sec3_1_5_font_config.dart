import 'package:flutter/material.dart';

class SecFontConfig extends StatelessWidget {
  const SecFontConfig({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.1.5 字体配置说明')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '字体使用步骤：',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              '1. 在 pubspec.yaml 的 flutter: 下声明 fonts\n'
              '2. 指定 font family 名称和 .ttf 文件路径\n'
              '3. 在 TextStyle 中通过 fontFamily 引用',
            ),
            SizedBox(height: 20),
            Text(
              '示例 (pubspec.yaml):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            SelectableText(
              'flutter:\n'
              '  fonts:\n'
              '    - family: MyFont\n'
              '      fonts:\n'
              '        - asset: assets/fonts/myfont.ttf',
              style: TextStyle(
                backgroundColor: Color(0xFFE0E0E0),
                fontFamily: 'monospace',
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
