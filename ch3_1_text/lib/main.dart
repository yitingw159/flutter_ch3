import 'package:flutter/material.dart';
import 'sec3_1_1_text_basic.dart';
import 'sec3_1_2_textstyle.dart';
import 'sec3_1_3_textspan.dart';
import 'sec3_1_4_default_style.dart';
import 'sec3_1_5_font_config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '第三章 文本及样式',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.1 文本及样式')),
      body: ListView(
        children: [
          _tile(context, '3.1.1 Text基本用法', const SecTextBasic()),
          _tile(context, '3.1.2 TextStyle', const SecTextStyle()),
          _tile(context, '3.1.3 TextSpan富文本', const SecTextSpan()),
          _tile(context, '3.1.4 DefaultTextStyle', const SecDefaultStyle()),
          _tile(context, '3.1.5 字体配置', const SecFontConfig()),
        ],
      ),
    );
  }

  ListTile _tile(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }
}
