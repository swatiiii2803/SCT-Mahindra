import 'package:flutter/material.dart';
import 'procurement_screen.dart';
import 'barcode_central_screen.dart';
import 'warehouse_allocation_screen.dart';
import 'parts_search_screen.dart';

class InventoryManagementScreen extends StatelessWidget {
  const InventoryManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventory Management')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuCard(context, 'Procurement', Icons.local_shipping, const ProcurementScreen()),
          _buildMenuCard(context, 'Barcode Central', Icons.qr_code, const BarcodeCentralScreen()),
          _buildMenuCard(context, 'Warehouse Alloc', Icons.warehouse, const WarehouseAllocationScreen()),
          _buildMenuCard(context, 'Parts & Accessories', Icons.search, const PartsSearchScreen()),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Widget targetScreen) {
    return Card(
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => targetScreen)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: Theme.of(context).primaryColor),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
