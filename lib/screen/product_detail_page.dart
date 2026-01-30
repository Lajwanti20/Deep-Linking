import 'package:flutter/material.dart';

class ProductDetailsPage extends StatelessWidget {
  final String? productId;
  const ProductDetailsPage({super.key, this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: Center(
        child: productId != null
            ? Text('Product ID: $productId', style: const TextStyle(fontSize: 24))
            : const Text('No product ID found', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
