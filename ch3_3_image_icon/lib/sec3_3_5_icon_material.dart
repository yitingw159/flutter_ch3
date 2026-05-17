import 'package:flutter/material.dart';

class SecMaterialIcon extends StatelessWidget {
  const SecMaterialIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.3.5 Material 图标')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 方式一：Icon组件（推荐）
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home, color: Colors.teal, size: 36),
                SizedBox(width: 24),
                Icon(Icons.favorite, color: Colors.red, size: 36),
                SizedBox(width: 24),
                Icon(Icons.settings, color: Colors.grey, size: 36),
              ],
            ),
            const SizedBox(height: 30),

            // 方式二：Unicode码点 + Text
            Text(
              '\uE88E  \uE87D  \uE8B8',
              style: const TextStyle(
                fontFamily: 'MaterialIcons',
                fontSize: 32,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 16),
            const Text('(Unicode码点方式)', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
