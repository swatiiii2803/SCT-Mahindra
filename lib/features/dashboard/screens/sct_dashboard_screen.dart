import 'package:flutter/material.dart';
import '../../../core/theme/app_typography.dart';
import '../widgets/featured_model_banner.dart';
import '../widgets/sales_trend_chart.dart';

class SctDashboardScreen extends StatelessWidget {
  const SctDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SCT Dashboard'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          FeaturedModelBanner(),
          SizedBox(height: 16),
          Text('Key Indicators', style: AppTypography.subHeaderStyle),
          SizedBox(height: 8),
          // Add metric cards here
          SizedBox(height: 16),
          SalesTrendChart(),
        ],
      ),
    );
  }
}
