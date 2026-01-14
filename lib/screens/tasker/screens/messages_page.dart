import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/widget/message_tile.dart';


class TaskerMessagesPage extends StatelessWidget {
  const TaskerMessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        title: const Text(
          'messages',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          messageTile(
            context,
            name: 'ade olamide',
            task: 'house cleaning',
            message: 'can you start by 4pm?',
            time: '2m ago',
            unread: true,
            status: 'active',
          ),
          messageTile(
            context,
            name: 'james cole',
            task: 'delivery task',
            message: 'thanks, payment sent',
            time: '1h ago',
            unread: false,
            status: 'completed',
          ),
          messageTile(
            context,
            name: 'amina bello',
            task: 'remote typing',
            message: 'can we renegotiate?',
            time: 'yesterday',
            unread: true,
            status: 'active',
          ),
        ],
      ),
    );
  }
}
