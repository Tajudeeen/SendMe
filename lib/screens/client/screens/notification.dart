import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/client/widgets/notification_card.dart';

class ClientNotificationPage extends StatelessWidget {
  const ClientNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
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

      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: const [
          NotificationCard(
            title: 'task accepted 🎉',
            message:
                'A tasker has accepted your delivery task and will contact you shortly.',
            time: '2 mins ago',
            unread: true,
          ),
          NotificationCard(
            title: 'task completed ✅',
            message:
                'Your cleaning task has been marked as completed. Leave a review.',
            time: '1 hour ago',
            unread: true,
          ),
          NotificationCard(
            title: 'payment successful',
            message:
                'Your payment for the shopping task was processed successfully.',
            time: 'yesterday',
          ),
          NotificationCard(
            title: 'new message',
            message:
                'You received a new message from a tasker regarding your task.',
            time: '2 days ago',
          ),
        ],
      ),
    );
  }
}

