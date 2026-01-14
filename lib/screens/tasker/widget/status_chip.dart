 import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

Widget statusChip(String status) {
    final bool active = status == 'active';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: active ? Colors.green.withOpacity(0.1) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 11,
          color: active ? Colors.green : SendmeColors.textMuted,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }