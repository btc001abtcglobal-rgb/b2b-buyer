import 'package:flutter/material.dart';

class ProductMediaScreen extends StatelessWidget {
  const ProductMediaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Product Gallery'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: PageView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return Center(
            child: Icon(
              Icons.image,
              size: 100,
              color: Colors.white.withValues(alpha: 0.5),
            ),
          );
        },
      ),
    );
  }
}
