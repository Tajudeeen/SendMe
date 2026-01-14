// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:send_me/component/colors.dart';

enum NotificationType { task, payment, system }

class TaskerNotification {
  final String title;
  final String message;
  final DateTime time;
  final bool isRead;
  final NotificationType type;

  TaskerNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.isRead,
    required this.type,
  });
}

class TaskerNotificationPage extends StatelessWidget {
  const TaskerNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = _mockNotifications();

    return Scaffold(
      backgroundColor: SendmeColors.bg,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        centerTitle: true,
        title: const Text(
          'notifications',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: notifications.isEmpty
          ? _emptyState()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final notification = notifications[index];
                return _notificationCard(notification);
              },
            ),
    );
  }

  Widget _notificationCard(TaskerNotification notification) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: notification.isRead
            ? SendmeColors.card
            : SendmeColors.primary.withOpacity(0.04),
        borderRadius: BorderRadius.circular(18),
        border: notification.isRead
            ? null
            : Border.all(color: SendmeColors.accent.withOpacity(0.4), width: 1),
        boxShadow: [
          BoxShadow(
            color: SendmeColors.primary.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _icon(notification.type),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: notification.isRead
                        ? FontWeight.w500
                        : FontWeight.w600,
                    color: SendmeColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  notification.message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: SendmeColors.textMuted,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  DateFormat('hh:mm a • dd MMM').format(notification.time),
                  style: const TextStyle(
                    fontSize: 12,
                    color: SendmeColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _icon(NotificationType type) {
    late IconData icon;
    late Color color;

    switch (type) {
      case NotificationType.task:
        icon = Icons.assignment;
        color = SendmeColors.accent;
        break;
      case NotificationType.payment:
        icon = Icons.account_balance_wallet;
        color = Colors.green;
        break;
      case NotificationType.system:
        icon = Icons.info_outline;
        color = SendmeColors.primary;
        break;
    }

    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.notifications_none,
            size: 64,
            color: SendmeColors.textMuted,
          ),
          SizedBox(height: 16),
          Text(
            'no notifications yet',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: SendmeColors.primary,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'updates about tasks and payments will appear here',
            style: TextStyle(color: SendmeColors.textMuted),
          ),
        ],
      ),
    );
  }

  List<TaskerNotification> _mockNotifications() {
    return [
      TaskerNotification(
        title: 'new task available',
        message: 'a delivery task is available near your location.',
        time: DateTime.now().subtract(const Duration(minutes: 8)),
        isRead: false,
        type: NotificationType.task,
      ),
      TaskerNotification(
        title: 'payment received',
        message: '₦5,000 has been added to your wallet.',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
        type: NotificationType.payment,
      ),
      TaskerNotification(
        title: 'task completed',
        message: 'you successfully completed a cleaning task.',
        time: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
        type: NotificationType.system,
      ),
    ];
  }
}
