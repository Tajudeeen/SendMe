import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/profile_header.dart';

Widget heroHeader() {
  return Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: SendmeColors.card,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        profileHeader(),
        const SizedBox(height: 12),
        Row(
          children: const [
            Icon(Icons.circle, color: Colors.green, size: 10),
            SizedBox(width: 8),
            Text(
              'available now',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
