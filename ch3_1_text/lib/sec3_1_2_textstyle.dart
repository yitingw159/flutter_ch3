import 'package:flutter/material.dart';

class SecTextStyle extends StatelessWidget {
  const SecTextStyle({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.1.2 TextStyle')),
      body: Center(
        child: Text(
          '你好 Flutter',
          style: TextStyle(
            color: Colors.deepPurple,
            fontSize: 24.0,
            height: 1.4,
            fontFamily: "Courier",
            background: Paint()..color = Colors.amber.shade200,
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.dashed,
          ),
        ),
      ),
    );
  }
}
