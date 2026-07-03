import 'package:flutter/material.dart';

class ReservationDashboardScreen extends StatelessWidget {
  const ReservationDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservations')),
      body: const Center(child: Text('Customer Booking Reservations Dashboard Screen')),
    );
  }
}
