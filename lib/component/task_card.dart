// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';


class TaskCard extends StatelessWidget {
  final String title;
  final String location;
  final String price;
  final String type;
  

  const TaskCard({
    super.key,
    required this.title,
    required this.location,
    required this.price,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: SendmeColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            location,
            style: TextStyle(color: SendmeColors.textMuted),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
             _TaskBadge(label: type),
              Text(
                price,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: SendmeColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskBadge extends StatelessWidget {
  final String label;

  const _TaskBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: SendmeColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: SendmeColors.primary,
        ),
      ),
    );
  }
}
