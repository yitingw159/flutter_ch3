import 'package:flutter/material.dart';

class SecBoxFit extends StatelessWidget {
  const SecBoxFit({super.key});

  final String imgPath = 'assets/images/demo.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.3.2 BoxFit 缩放模式')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _item('fill (拉伸填满)', BoxFit.fill),
            _item('contain (包含)', BoxFit.contain),
            _item('cover (覆盖)', BoxFit.cover),
            _item('fitWidth (宽度适配)', BoxFit.fitWidth),
            _item('fitHeight (高度适配)', BoxFit.fitHeight),
            _item('none (不适应)', BoxFit.none),
            _item('scaleDown (缩小)', BoxFit.scaleDown),
          ],
        ),
      ),
    );
  }

  Widget _item(String label, BoxFit fit) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Container(
            color: Colors.grey.shade300,
            width: 160,
            height: 80,
            child: Image.asset(imgPath, fit: fit),
          ),
        ],
      ),
    );
  }
}
