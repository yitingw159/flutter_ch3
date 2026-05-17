import 'package:flutter/material.dart';

class SecCustomIcon extends StatelessWidget {
  const SecCustomIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.3.6 自定义字体图标')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '使用步骤：',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text('1. 从 iconfont.cn 下载 .ttf 字体文件'),
            const Text('2. 放入 fonts/ 目录'),
            const Text('3. 在 pubspec.yaml 中声明字体'),
            const Text('4. 通过 IconData 引用图标\n'),
            const SizedBox(height: 16),

            const Text(
              'pubspec.yaml 配置示例:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: const SelectableText(
                'flutter:\n'
                '  fonts:\n'
                '    - family: myIcon\n'
                '      fonts:\n'
                '        - asset: fonts/iconfont.ttf',
                style: TextStyle(fontFamily: 'monospace', fontSize: 13),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Dart 使用示例:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: const SelectableText(
                'class MyIcons {\n'
                '  static const IconData book = IconData(\n'
                '    0xe614,\n'
                "    fontFamily: 'myIcon',\n"
                '  );\n'
                '}\n\n'
                '// 使用\n'
                'Icon(MyIcons.book, color: Colors.purple)',
                style: TextStyle(fontFamily: 'monospace', fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
