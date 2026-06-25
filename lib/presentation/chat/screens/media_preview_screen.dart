import 'package:flutter/material.dart';

class MediaPreviewScreen extends StatelessWidget {
  const MediaPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: const Center(
        child: Icon(Icons.image, size: 100, color: Colors.white),
      ),
    );
  }
}
