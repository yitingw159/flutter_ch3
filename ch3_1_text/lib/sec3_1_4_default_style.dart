import 'package:flutter/material.dart';

class SecDefaultStyle extends StatelessWidget {
  const SecDefaultStyle({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3.1.4 DefaultTextStyle')),
      body: DefaultTextStyle(
        style: const TextStyle(color: Colors.teal, fontSize: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('继承默认样式'),
              const Text('同样继承默认样式'),
              const Text(
                '覆盖默认样式',
                style: TextStyle(
                  color: Colors.orange,
                  inherit: false,
                  fontSize: 26,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
