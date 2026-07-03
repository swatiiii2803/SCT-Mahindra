import 'package:flutter/material.dart';

class FeaturedModelBanner extends StatelessWidget {
  const FeaturedModelBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Colors.red.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'Featured Model: Mahindra Novo 755 DI',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
