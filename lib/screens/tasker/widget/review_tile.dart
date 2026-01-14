import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class ReviewTile extends StatelessWidget {
  final String name;
  final String comment;

  const ReviewTile({super.key, required this.name, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: SendmeColors.accent.withOpacity(0.2),
          child: Text(
            name[0].toUpperCase(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: SendmeColors.primary,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(
                comment,
                style: const TextStyle(
                  color: SendmeColors.textMuted,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
