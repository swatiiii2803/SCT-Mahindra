import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/badges/status_badge.dart';

class ReservationDashboardScreen extends StatelessWidget {
  const ReservationDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: AppTheme.mahindraRed),
          onPressed: () {},
        ),
        title: const Text(
          'Mahindra Dealer',
          style: TextStyle(
            color: AppTheme.mahindraRed,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black54),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0, left: 8.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: const NetworkImage(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBNTLNH5pRixjc28GVVxBIo2qel7-VHMau7Nga_dW5uDdAYqAa0iuH3HtUa33scBBxDnljm5yMtGGsr69I97pPTP6Mndp-APifW9-3rvKj4bSFDUUd3Gl6pc8_HoWKYyDY1Flxf4Flf6vyFTB28ET9wtD5023aBLa1_UfpeC2RLC6nIC5iAtpMV_hcPCIwKu7YemECI4Q4-xxHkp7eoRuirGLnvErQgDvTz7VBVKYWIMK6b5PatMEgbdA',
              ),
              backgroundColor: Colors.grey.shade200,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero / Main Reservation Card
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reservation\nDashboard',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.mahindraRed,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Manage dealership inventory allocations, technician assignments, and pending pickups with precision and ease.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Reserve Item Action Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                      label: const Text(
                        'Reserve Item',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.mahindraRed,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        elevation: 2,
                      ),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Action Grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 2.2,
                    children: [
                      _buildQuickAction(Icons.cancel_outlined, 'Release'),
                      _buildQuickAction(Icons.engineering_outlined, 'Assign Tech'),
                      _buildQuickAction(Icons.qr_code_scanner, 'Scan Item'),
                      _buildQuickAction(Icons.visibility_outlined, 'View All'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // KPI Grid (Horizontal list or cards)
            _buildKPICards(context),

            const SizedBox(height: 24),

            // Recent Reservations Title row
            Row(
              mainAxisAlignment: MainAxisAlignment.between,
              children: [
                const Text(
                  'Recent Reservations',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Text(
                    'See All',
                    style: TextStyle(
                      color: AppTheme.mahindraRed,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  label: const Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: AppTheme.mahindraRed,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Reservations List Table/Container
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  // List header row
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(24.0),
                        topRight: Radius.circular(24.0),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.between,
                      children: [
                        Text(
                          'Item Details',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54,
                          ),
                        ),
                        Text(
                          'Reserved By',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Item Rows
                  _buildReservationItem(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuDak2Fiskl4wuCE5DzPftZi9zv-upMbPI-c23ZrYtBJHFqTXNRtUdFWOzvnXsp0zNGlpy7Vk9ZWRbzZH9IKTjNT75q8_52pZUfULTwDwPmfySw0-qlWnsSzFm4wDoliXBfkqPqUZyy7tDdO1CR3xnziBkA1O2NIhgyN25G4illPGxNENPPGWeXB1N5ai7EKr0gNJlHxeYFU38Ao1nxrLnXBonUXN-NQOyz6PSBNcaWHNPmW5oXwWPVGUA',
                    'Mahindra 575 DI SP',
                    'Serial: MH-2023-TR-552',
                    'Rajesh Sharma',
                    'AgriSolutions Ltd.',
                    'Active',
                    AppTheme.mahindraRed,
                  ),
                  _buildReservationItem(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBx3dKWrrHWW-_S_E8tCXxKtKN2WMZUHUNIkJTY5sCg5lkmI-jPYBgH52AQ8S0R-vs9qLKYLujBFH8mGOjcL9P21lDdFAV5DMMmkibNhPXwAS_wbp18k5otyfezxLwekFQHBEttvBq_3EvDzrgNARdUsTbdOE62WMFlNY6z6kSgeGcLW5lt51KcVfMxCAZtTNgvIqzknn3yRyP4udZ726u8PRgy_WYY2bmRohRLvugb8oPQSCTc8xqhvQ',
                    'Arjun Novo 605 DI-i',
                    'Serial: MH-2024-TR-901',
                    'Amit Patel',
                    'Individual Owner',
                    'Pickup Pending',
                    Colors.orange,
                  ),
                  _buildReservationItem(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBdTkQViPnecECyCMlmlYKPEu9mdJ6UlxhhROaCtyPlABn_nm-0DyHJyN_Ooaa8YJCoGL7nIE1Yba5X8IJdV5Uw2bQbBIHueqTDDy6d4vwazkhj25VuY9j8tQ5fS0URMPVVbIbodGgTCqKaCicptMnZfAKo003b4hUuELmWv3ipHHhM3WYjc4XSvnsqp11EjYcw45l2cYJb7pWuxkTOtRTMKrdcf40xW0s3VzYVC9O07RkS23VetSqV0w',
                    'Accessory: Bumper Guard',
                    'Part: ACC-2991-BG',
                    'Service Center A',
                    'Internal Transfer',
                    'Expired',
                    Colors.grey,
                  ),

                  // Load More Button
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Text(
                        'Load More',
                        style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
                      ),
                      label: const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // Padding for floating navbar
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.0),
          onTap: () {},
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppTheme.mahindraRed, size: 24),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKPICards(BuildContext context) {
    return Column(
      children: [
        _buildKPICard(
          'Reserved Items',
          '24',
          '+12% from yesterday',
          Icons.bookmark_outline,
          Icons.trending_up,
          AppTheme.mahindraRed,
        ),
        const SizedBox(height: 12),
        _buildKPICard(
          'Pending Pickup',
          '08',
          '3 Urgent requests',
          Icons.schedule_outlined,
          Icons.priority_high,
          AppTheme.mahindraRed,
        ),
        const SizedBox(height: 12),
        _buildKPICard(
          'Expired Reservations',
          '03',
          'Cleared every 24h',
          Icons.event_busy_outlined,
          Icons.history,
          Colors.black54,
        ),
      ],
    );
  }

  Widget _buildKPICard(
    String title,
    String value,
    String subText,
    IconData backgroundIcon,
    IconData statusIcon,
    Color accentColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.between,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                value,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: accentColor == Colors.black54 ? Colors.black87 : accentColor,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(statusIcon, size: 14, color: accentColor),
                  const SizedBox(width: 4),
                  Text(
                    subText,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Icon(
            backgroundIcon,
            size: 48,
            color: accentColor.withOpacity(0.1),
          ),
        ],
      ),
    );
  }

  Widget _buildReservationItem(
    String imageUrl,
    String itemName,
    String identifier,
    String clientName,
    String clientOrg,
    String status,
    Color statusColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade100),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Item Image
          Container(
            width: 56,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8.0),
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
              border: Border.all(color: Colors.grey.shade200),
            ),
          ),
          const SizedBox(width: 12),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  identifier,
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.between,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          clientName,
                          style: const TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        Text(
                          clientOrg,
                          style: const TextStyle(fontSize: 10, color: Colors.black54),
                        ),
                      ],
                    ),
                    StatusBadge(
                      label: status,
                      color: statusColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
