import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

Widget aboutSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
      Text(
        'about',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      SizedBox(height: 8),
      Text(
        'reliable tasker with 3+ years experience. '
        'focused on speed, cleanliness, and clear communication.',
        style: TextStyle(
          height: 1.5,
          color: SendmeColors.textMuted,
        ),
      ),
    ],
  );
}
