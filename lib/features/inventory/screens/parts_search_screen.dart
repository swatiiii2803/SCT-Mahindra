import 'package:flutter/material.dart';

class PartsSearchScreen extends StatelessWidget {
  const PartsSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Inventory')),
      body: const Center(child: Text('Parts & Accessories Lookup Screen')),
    );
  }
}
