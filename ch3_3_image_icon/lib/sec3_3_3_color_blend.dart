import 'package:flutter/material.dart';

class SecColorBlend extends StatelessWidget {
  const SecColorBlend({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.3.3 颜色混合')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('原图:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Image.asset('assets/images/demo.png', width: 120),
            const SizedBox(height: 16),

            const Text(
              'difference (差值) + 蓝色:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Image.asset(
              'assets/images/demo.png',
              width: 120,
              color: Colors.blue,
              colorBlendMode: BlendMode.difference,
            ),
            const SizedBox(height: 16),

            const Text(
              'multiply (正片叠底) + 红色:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Image.asset(
              'assets/images/demo.png',
              width: 120,
              color: Colors.red,
              colorBlendMode: BlendMode.multiply,
            ),
          ],
        ),
      ),
    );
  }
}
