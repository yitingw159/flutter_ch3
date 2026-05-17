import 'package:flutter/material.dart';

class SecTextSpan extends StatelessWidget {
  const SecTextSpan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.1.3 TextSpan富文本')),
      body: Center(
        child: Text.rich(
          TextSpan(
            children: [
              const TextSpan(text: '商品价格: ', style: TextStyle(fontSize: 18)),
              TextSpan(
                text: '¥99.9',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
