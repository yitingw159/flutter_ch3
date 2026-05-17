import 'package:flutter/material.dart';

class SecOutlined extends StatelessWidget {
  const SecOutlined({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.2.3 OutlinedButton 边框按钮')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(onPressed: () {}, child: const Text('边框按钮')),
            const SizedBox(height: 20),
            const OutlinedButton(onPressed: null, child: Text('不可点击')),
          ],
        ),
      ),
    );
  }
}
