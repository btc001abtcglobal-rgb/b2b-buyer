import 'package:flutter/material.dart';
import 'package:b2b_buyer/config/app_colors.dart';

class SupplierTypeFilterScreen extends StatefulWidget {
  const SupplierTypeFilterScreen({super.key});

  @override
  State<SupplierTypeFilterScreen> createState() =>
      _SupplierTypeFilterScreenState();
}

class _SupplierTypeFilterScreenState extends State<SupplierTypeFilterScreen> {
  bool _verified = false;
  bool _manufacturer = false;
  bool _wholesaler = false;
  bool _exporter = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supplier Type'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0.5,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('APPLY',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: ListView(
        children: [
          CheckboxListTile(
            title: const Text('Verified Supplier'),
            subtitle: const Text('Show only verified sellers'),
            value: _verified,
            activeColor: AppColors.primary,
            onChanged: (val) => setState(() => _verified = val ?? false),
          ),
          CheckboxListTile(
            title: const Text('Manufacturer / OEM'),
            value: _manufacturer,
            activeColor: AppColors.primary,
            onChanged: (val) => setState(() => _manufacturer = val ?? false),
          ),
          CheckboxListTile(
            title: const Text('Wholesaler / Distributor'),
            value: _wholesaler,
            activeColor: AppColors.primary,
            onChanged: (val) => setState(() => _wholesaler = val ?? false),
          ),
          CheckboxListTile(
            title: const Text('Exporter'),
            value: _exporter,
            activeColor: AppColors.primary,
            onChanged: (val) => setState(() => _exporter = val ?? false),
          ),
        ],
      ),
    );
  }
}
