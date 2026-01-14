// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/task_card.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('tasks'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: SendmeColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: ListView(
          children: [
            // filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(label: 'all'),
                  _FilterChip(label: 'onsite'),
                  _FilterChip(label: 'remote'),
                  _FilterChip(label: 'urgent'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // task cards
            TaskCard(
              title: 'house cleaning',
              location: 'lekki',
              price: '₦8,000',
              type: 'onsite',
            ),
            TaskCard(
              title: 'typing job',
              location: 'remote',
              price: '₦5,000',
              type: 'remote',
            ),
            TaskCard(
              title: 'plumbing fix',
              location: 'ikeja',
              price: '₦12,000',
              type: 'onsite',
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;

  const _FilterChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SendmeColors.primary.withOpacity(0.2)),
      ),
      child: Text(label, style: TextStyle(color: SendmeColors.primary)),
    );
  }
}
