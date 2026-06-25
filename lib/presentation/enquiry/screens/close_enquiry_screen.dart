import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class CloseEnquiryScreen extends StatelessWidget {
  const CloseEnquiryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Close Enquiry'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Why are you closing this enquiry?',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 16),
            RadioListTile(
              value: 1,
              groupValue: 1,
              onChanged: (val) {},
              title: const Text('Requirement Fulfilled'),
            ),
            RadioListTile(
              value: 2,
              groupValue: 1,
              onChanged: (val) {},
              title: const Text('Found Supplier Elsewhere'),
            ),
            RadioListTile(
              value: 3,
              groupValue: 1,
              onChanged: (val) {},
              title: const Text('No Longer Needed'),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Actually pop twice typically
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Confirm Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
