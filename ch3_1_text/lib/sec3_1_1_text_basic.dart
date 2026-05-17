import 'package:flutter/material.dart';

class SecTextBasic extends StatelessWidget {
  const SecTextBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.1.1 Text基本属性')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // textAlign
            const Text('左对齐文本示例', textAlign: TextAlign.left),
            const SizedBox(height: 10),

            // maxLines + overflow
            const Text(
              '这是一段超长文本用于测试maxLines和overflow效果，当文本超出两行时会被截断显示省略号',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),

            // textScaleFactor
            Text('放大1.5倍显示的文本', textScaleFactor: 1.5),
          ],
        ),
      ),
    );
  }
}
