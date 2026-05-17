import 'package:flutter/material.dart';

class SecIconLabeled extends StatelessWidget {
  const SecIconLabeled({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.2.5 带图标按钮')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: const Text('发送'),
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('新增'),
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              icon: const Icon(Icons.info_outline),
              label: const Text('查看详情'),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
