import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class RaiseTicketScreen extends StatelessWidget {
  const RaiseTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Raise a Ticket'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField(
              decoration: const InputDecoration(
                  labelText: 'Issue Type', border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'order', child: Text('Order Related')),
                DropdownMenuItem(
                    value: 'payment', child: Text('Payment Issue')),
                DropdownMenuItem(
                    value: 'technical', child: Text('Technical Error')),
              ],
              onChanged: (val) {},
            ),
            const SizedBox(height: 16),
            TextFormField(
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Describe your issue',
                border: OutlineInputBorder(),
                hintText: 'Please provide as much detail as possible...',
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Ticket Submitted')));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white),
                child: const Text('Submit Ticket'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
