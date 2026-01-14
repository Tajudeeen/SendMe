// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

Widget verifiedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.verified, color: Colors.green, size: 16),
          SizedBox(width: 4),
          Text('verified', style: TextStyle(color: Colors.green)),
        ],
      ),
    );
  }