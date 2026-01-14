import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/widget/bottom_action.dart';

class TaskDetailPage extends StatelessWidget {
  final String title;
  final int pay;
  final double distanceKm;
  final String estimatedTime;
  final String urgency;
  final String description;
  final String pickupAddress;
  final String dropoffAddress;

  const TaskDetailPage({
    super.key,
    required this.title,
    required this.pay,
    required this.distanceKm,
    required this.estimatedTime,
    required this.urgency,
    required this.description,
    required this.pickupAddress,
    required this.dropoffAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        backgroundColor: SendmeColors.bg,
        elevation: 0,
        iconTheme: const IconThemeData(color: SendmeColors.primary),
        title: Text(
          'task details',
          style: const TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(25, 20, 25, 80),
        child: ListView(
          children: [
            _headerSection(),
            const SizedBox(height: 20),
            _keyInfoRow(),
            const SizedBox(height: 30),
            _descriptionSection(),
            const SizedBox(height: 30),
            _locationSection(),
          ],
        ),
      ),

      bottomNavigationBar: bottomAction(context),
    );
  }

  Widget _headerSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: SendmeColors.primary,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            gradient: SendmeColors.sendmeGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            '₦$pay',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ),
      ],
    );
  }

  Widget _keyInfoRow() {
    Color urgencyColor = urgency.toLowerCase() == 'urgent'
        ? Colors.red
        : SendmeColors.accent;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _infoChip(
          Icons.location_on_outlined,
          '${distanceKm.toStringAsFixed(1)} km',
        ),
        _infoChip(Icons.timer_outlined, estimatedTime),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: urgencyColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            urgency.toUpperCase(),
            style: TextStyle(fontWeight: FontWeight.w700, color: urgencyColor),
          ),
        ),
      ],
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: SendmeColors.primary, size: 20),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: SendmeColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _descriptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'description',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: SendmeColors.primary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontSize: 14,
            color: SendmeColors.textMuted,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _locationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'pickup location',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: SendmeColors.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          pickupAddress,
          style: const TextStyle(fontSize: 14, color: SendmeColors.textMuted),
        ),
        const SizedBox(height: 20),
        const Text(
          'dropoff location',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: SendmeColors.primary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          dropoffAddress,
          style: const TextStyle(fontSize: 14, color: SendmeColors.textMuted),
        ),
      ],
    );
  }
}
