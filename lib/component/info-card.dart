// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';


Widget infoCard({
  required String title,
  required List<Widget> children,
}) {
  return Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: SendmeColors.card,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 14),
        ...children,
      ],
    ),
  );
}
