import 'package:flutter/material.dart';

class SecRepeat extends StatelessWidget {
  const SecRepeat({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.3.4 平铺重复')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'noRepeat (不重复):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Image.asset(
              'assets/images/demo.png',
              width: 160,
              height: 60,
              repeat: ImageRepeat.noRepeat,
            ),
            const SizedBox(height: 16),

            const Text(
              'repeatX (水平平铺):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Image.asset(
              'assets/images/demo.png',
              width: 160,
              height: 60,
              repeat: ImageRepeat.repeatX,
            ),
            const SizedBox(height: 16),

            const Text(
              'repeatY (垂直平铺):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Image.asset(
              'assets/images/demo.png',
              width: 100,
              height: 180,
              repeat: ImageRepeat.repeatY,
            ),
            const SizedBox(height: 16),

            const Text(
              'repeat (双向平铺):',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Image.asset(
              'assets/images/demo.png',
              width: 160,
              height: 140,
              repeat: ImageRepeat.repeat,
            ),
          ],
        ),
      ),
    );
  }
}
