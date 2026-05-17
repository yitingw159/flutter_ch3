import 'package:flutter/material.dart';

class SecImageLoad extends StatelessWidget {
  const SecImageLoad({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.3.1 Image 加载图片')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '从 Asset 加载:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // 方式一：AssetImage
            Image(
              image: const AssetImage('assets/images/demo.png'),
              width: 120,
            ),
            const SizedBox(height: 10),
            const Divider(),
            const SizedBox(height: 10),
            const Text(
              '快捷写法 Image.asset:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            // 方式二：Image.asset
            Image.asset('assets/images/demo.png', width: 150),
            const SizedBox(height: 20),
            const Text(
              '设置宽高:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Image.asset('assets/images/demo.png', width: 200, height: 80),
          ],
        ),
      ),
    );
  }
}
