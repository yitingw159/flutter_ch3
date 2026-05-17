import 'package:flutter/material.dart';

class SecIconBtn extends StatelessWidget {
  const SecIconBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.2.4 IconButton 图标按钮')),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.thumb_up),
              tooltip: '点赞',
            ),
            const SizedBox(width: 30),
            const IconButton(onPressed: null, icon: Icon(Icons.star)),
          ],
        ),
      ),
    );
  }
}
