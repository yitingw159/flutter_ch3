import 'package:flutter/material.dart';
import 'sec3_3_1_image_load.dart';
import 'sec3_3_2_boxfit.dart';
import 'sec3_3_3_color_blend.dart';
import 'sec3_3_4_repeat.dart';
import 'sec3_3_5_icon_material.dart';
import 'sec3_3_6_icon_custom.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '3.3 图片及Icon',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.orange),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.3 图片及Icon')),
      body: ListView(
        children: [
          _tile(context, '3.3.1 Image加载', const SecImageLoad()),
          _tile(context, '3.3.2 BoxFit模式', const SecBoxFit()),
          _tile(context, '3.3.3 颜色混合', const SecColorBlend()),
          _tile(context, '3.3.4 平铺重复', const SecRepeat()),
          _tile(context, '3.3.5 Material图标', const SecMaterialIcon()),
          _tile(context, '3.3.6 自定义字体图标', const SecCustomIcon()),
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
