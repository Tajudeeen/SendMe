// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:intl/intl.dart' as intl;

enum TaskStatus { completed, cancelled, inProgress }

class TaskHistoryItem {
  final String title;
  final String category;
  final DateTime date;
  final double amount;
  final TaskStatus status;

  TaskHistoryItem({
    required this.title,
    required this.category,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class TaskerTaskHistoryPage extends StatelessWidget {
  const TaskerTaskHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = _mockTasks();

    return Scaffold(
      backgroundColor: SendmeColors.bg,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        centerTitle: true,
        title: const Text(
          'task history',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: tasks.isEmpty
          ? _emptyState()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final task = tasks[index];
                return _taskCard(task);
              },
            ),
    );
  }

  Widget _taskCard(TaskHistoryItem task) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: SendmeColors.primary.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // top row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                task.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: SendmeColors.primary,
                ),
              ),
              _statusChip(task.status),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            task.category,
            style: const TextStyle(fontSize: 13, color: SendmeColors.textMuted),
          ),

          const SizedBox(height: 14),

          // bottom row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: SendmeColors.textMuted,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    intl.DateFormat('dd MMM, yyyy').format(task.date),
                    style: const TextStyle(
                      fontSize: 13,
                      color: SendmeColors.textMuted,
                    ),
                  ),
                ],
              ),
              Text(
                task.status == TaskStatus.completed
                    ? '+₦${task.amount.toStringAsFixed(0)}'
                    : '₦0',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: task.status == TaskStatus.completed
                      ? Colors.green
                      : SendmeColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusChip(TaskStatus status) {
    late Color color;
    late String label;

    switch (status) {
      case TaskStatus.completed:
        color = Colors.green;
        label = 'completed';
        break;
      case TaskStatus.cancelled:
        color = Colors.redAccent;
        label = 'cancelled';
        break;
      case TaskStatus.inProgress:
        color = SendmeColors.accent;
        label = 'in progress';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.history, size: 60, color: SendmeColors.textMuted),
          SizedBox(height: 14),
          Text(
            'no task history yet',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: SendmeColors.primary,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'completed tasks will appear here',
            style: TextStyle(color: SendmeColors.textMuted),
          ),
        ],
      ),
    );
  }

  List<TaskHistoryItem> _mockTasks() {
    return [
      TaskHistoryItem(
        title: 'deliver groceries',
        category: 'delivery',
        date: DateTime(2025, 12, 20),
        amount: 3500,
        status: TaskStatus.completed,
      ),
      TaskHistoryItem(
        title: 'clean apartment',
        category: 'cleaning',
        date: DateTime(2025, 12, 18),
        amount: 5000,
        status: TaskStatus.completed,
      ),
      TaskHistoryItem(
        title: 'fix leaking sink',
        category: 'repairs',
        date: DateTime(2025, 12, 14),
        amount: 0,
        status: TaskStatus.cancelled,
      ),
      TaskHistoryItem(
        title: 'shopping assistance',
        category: 'shopping',
        date: DateTime(2025, 12, 12),
        amount: 0,
        status: TaskStatus.inProgress,
      ),
    ];
  }
}
