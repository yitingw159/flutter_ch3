import 'package:flutter/material.dart';
import 'sec3_2_1_elevated.dart';
import 'sec3_2_2_textbutton.dart';
import 'sec3_2_3_outlined.dart';
import 'sec3_2_4_iconbutton.dart';
import 'sec3_2_5_icon_labeled.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '3.2 按钮',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.2 按钮')),
      body: ListView(
        children: [
          _tile(context, '3.2.1 ElevatedButton', const SecElevated()),
          _tile(context, '3.2.2 TextButton', const SecTextBtn()),
          _tile(context, '3.2.3 OutlinedButton', const SecOutlined()),
          _tile(context, '3.2.4 IconButton', const SecIconBtn()),
          _tile(context, '3.2.5 带图标按钮', const SecIconLabeled()),
        ],
      ),
    );
  }

  ListTile _tile(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => page)); },
    );
  }
}
