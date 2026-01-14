import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

Widget profileHeader() {
  return Center(
    child: Column(
      children: [
        const CircleAvatar(
          radius: 42,
          backgroundColor: SendmeColors.card,
          child: Icon(Icons.person, size: 42),
        ),
        const SizedBox(height: 10),
        const Text(
          'tajudeen isah',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          'tajudeen@email.com',
          style: TextStyle(color: SendmeColors.textMuted),
        ),
      ],
    ),
  );
}
