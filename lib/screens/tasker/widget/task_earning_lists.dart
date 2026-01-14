import 'package:flutter/material.dart';
import 'package:send_me/screens/tasker/widget/task_tile.dart';

Widget taskEarningsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'recent tasks',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 14),
        taskTile(
          title: 'house cleaning',
          client: 'client: amaka',
          amount: 15000,
          status: 'completed',
        ),
        taskTile(
          title: 'plumbing repair',
          client: 'client: john',
          amount: 30000,
          status: 'escrow',
        ),
      ],
    );
  }