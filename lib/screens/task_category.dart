import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class OtherTasksCategoryPage extends StatelessWidget {
  const OtherTasksCategoryPage({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'name': 'House Cleaning', 'icon': Icons.cleaning_services},
    {'name': 'Plumbing', 'icon': Icons.plumbing},
    {'name': 'Typing & Data Entry', 'icon': Icons.keyboard},
    {'name': 'Electrician', 'icon': Icons.electrical_services},
    {'name': 'Delivery', 'icon': Icons.delivery_dining},
    {'name': 'Carpentry', 'icon': Icons.build},
    {'name': 'Painting', 'icon': Icons.format_paint},
    {'name': 'Gardening', 'icon': Icons.grass},
    {'name': 'Tutoring', 'icon': Icons.school},
    {'name': 'Graphic Design', 'icon': Icons.design_services},
    {'name': 'Software Development', 'icon': Icons.code},
    {'name': 'Photography', 'icon': Icons.camera_alt_outlined},
    {'name': 'Event Planning', 'icon': Icons.event},
    {'name': 'Mechanic', 'icon': Icons.car_repair},
    {'name': 'Cleaning Services', 'icon': Icons.cleaning_services_outlined},
    {'name': 'Catering', 'icon': Icons.restaurant_menu},
    {'name': 'Hairdressing', 'icon': Icons.content_cut},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Other Tasks Category'),
        centerTitle: true,
        elevation: 1,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const Divider(height: 24),
        itemBuilder: (context, index) {
          final category = categories[index];
          return ListTile(
            leading: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SendmeColors.sendmeGradient,
              ),
              padding: const EdgeInsets.all(10),
              child: Icon(
                category['icon'] as IconData,
                color: Colors.white,
                size: 28,
              ),
            ),
            title: Text(
              category['name'] as String,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 17,
                color: SendmeColors.primary,
              ),
            ),
            trailing: const Icon(
              Icons.chevron_right,
              color: SendmeColors.primary,
            ),
            onTap: () {
              // Handle category tap
            },
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
          );
        },
      ),
    );
  }
}
