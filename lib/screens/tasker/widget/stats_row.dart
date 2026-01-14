import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/client/widgets/stat_item.dart';

Widget statsRow() {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      color: SendmeColors.card,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.black.withOpacity(0.05)),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        StatItem(label: 'jobs', value: '128'),
        StatItem(label: 'rating', value: '4.9'),
        StatItem(label: 'response', value: '<10m'),
      ],
    ),
  );
}
