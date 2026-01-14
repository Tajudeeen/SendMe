import 'package:flutter/material.dart';
import 'package:send_me/screens/tasker/widget/skill_chip.dart';

Widget skillsSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'services',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 12),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: const [
          SkillChip('house cleaning'),
          SkillChip('laundry'),
          SkillChip('errand running'),
          SkillChip('delivery'),
        ],
      ),
    ],
  );
}
