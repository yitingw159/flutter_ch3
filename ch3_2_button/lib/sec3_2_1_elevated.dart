import 'package:flutter/material.dart';

class SecElevated extends StatelessWidget {
  const SecElevated({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.2.1 ElevatedButton 漂浮按钮')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 正常状态
            ElevatedButton(onPressed: () {}, child: const Text('普通按钮')),
            const SizedBox(height: 20),
            // 禁用状态（不传onPressed）
            const ElevatedButton(onPressed: null, child: Text('禁用按钮')),
          ],
        ),
      ),
    );
  }
}
