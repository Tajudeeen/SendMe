import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/widget/verify_badge.dart';

Widget profileHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 34,
          backgroundColor: SendmeColors.primary,
          child: const Icon(Icons.person, color: Colors.white, size: 34),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'daniel okoye',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: SendmeColors.primary,
                ),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.star, color: SendmeColors.accent, size: 16),
                  SizedBox(width: 4),
                  Text('4.8 • 126 jobs'),
                ],
              ),
            ],
          ),
        ),
        verifiedBadge(),
      ],
    );
  }