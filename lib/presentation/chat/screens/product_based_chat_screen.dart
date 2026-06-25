import 'package:flutter/material.dart';

import 'seller_chat_screen.dart'; // Reuse chat UI logic or layout

class ProductBasedChatScreen extends StatelessWidget {
  const ProductBasedChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // This could just be the SellerChatScreen with an initial product card attachment
    return const SellerChatScreen();
  }
}
