import 'package:flutter/material.dart';

class SalesTrendChart extends StatelessWidget {
  const SalesTrendChart({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sales Trend (Jan - Jun)', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 100, child: Center(child: Text('[Sales Trend Bar Chart Mock]'))),
          ],
        ),
      ),
    );
  }
}
