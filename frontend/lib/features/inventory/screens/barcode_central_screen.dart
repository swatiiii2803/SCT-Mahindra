import 'package:flutter/material.dart';

class BarcodeCentralScreen extends StatelessWidget {
  const BarcodeCentralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Barcode Central')),
      body: const Center(child: Text('Barcode Generator Screen')),
    );
  }
}
