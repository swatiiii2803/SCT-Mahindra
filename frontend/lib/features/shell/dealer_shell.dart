import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../dashboard/screens/sct_dashboard_screen.dart';
import '../inventory/screens/inventory_management_screen.dart';
import '../sales/screens/reservation_dashboard_screen.dart';
import '../pdi/screens/pdi_verification_screen.dart';

class DealerShell extends StatefulWidget {
  const DealerShell({super.key});

  @override
  State<DealerShell> createState() => _DealerShellState();
}

class _DealerShellState extends State<DealerShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const SctDashboardScreen(),
    const InventoryManagementScreen(),
    const ReservationDashboardScreen(),
    const PdiVerificationScreen(),
    const Scaffold(body: Center(child: Text('Profile Screen'))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: AppTheme.mahindraRed,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.precision_manufacturing), label: 'Inventory'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Sales'),
          BottomNavigationBarItem(icon: Icon(Icons.build_circle), label: 'Service'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
