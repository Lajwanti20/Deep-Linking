import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Center(
        child: Text(
          'Use adb to test deep links:\nhttps://example.com/product?id=123',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
