// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class TaskHistoryPage extends StatelessWidget {
  final List<Task> tasks;

  const TaskHistoryPage({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        title: const Text('Task History'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        foregroundColor: SendmeColors.primary,
      ),
      body: tasks.isEmpty
          ? _emptyState()
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              itemCount: tasks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 20),
              itemBuilder: (context, index) {
                final task = tasks[index];
                return _taskCard(task);
              },
            ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 64, color: SendmeColors.textMuted),
          const SizedBox(height: 20),
          Text(
            'No tasks history yet',
            style: TextStyle(
              color: SendmeColors.textMuted,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Once you complete tasks, they will appear here.',
            style: TextStyle(
              color: SendmeColors.textMuted.withOpacity(0.7),
              fontSize: 15,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _taskCard(Task task) {
    final statusColor = _getStatusColor(task.status);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: SendmeColors.primary.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.task_alt, color: statusColor, size: 38),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    color: SendmeColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  task.category,
                  style: TextStyle(
                    fontSize: 14,
                    color: SendmeColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Completed on ${_formatDate(task.completedDate)}',
                  style: TextStyle(
                    fontSize: 13,
                    color: SendmeColors.textMuted.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 14),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Text(
              task.status.name.toUpperCase(),
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.completed:
        return Colors.green;
      case TaskStatus.pending:
        return Colors.orange;
      case TaskStatus.cancelled:
        return Colors.red;
    }
  }

  String _formatDate(DateTime date) {
    // simple dd MMM yyyy format
    return '${date.day.toString().padLeft(2, '0')} '
        '${_monthName(date.month)} '
        '${date.year}';
  }

  String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}

enum TaskStatus { completed, pending, cancelled }

class Task {
  final String title;
  final String category;
  final DateTime completedDate;
  final TaskStatus status;

  Task({
    required this.title,
    required this.category,
    required this.completedDate,
    required this.status,
    required String id,
  });
}
