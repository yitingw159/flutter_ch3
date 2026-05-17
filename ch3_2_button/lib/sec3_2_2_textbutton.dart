import 'package:flutter/material.dart';

class SecTextBtn extends StatelessWidget {
  const SecTextBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.2.2 TextButton 文本按钮')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(onPressed: () {}, child: const Text('文本按钮')),
            const SizedBox(height: 20),
            const TextButton(onPressed: null, child: Text('已禁用')),
          ],
        ),
      ),
    );
  }
}
