import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

Widget chatList() {
  final List<Map<String, dynamic>> messages = [
    {'text': 'hello, are you available?', 'isMe': false},
    {'text': 'yes, i am. what do you need?', 'isMe': true},
  ];

  return ListView.builder(
    padding: const EdgeInsets.all(16),
    itemCount: messages.length,
    itemBuilder: (context, index) {
      final message = messages[index];
      return Align(
        alignment: message['isMe']
            ? Alignment.centerRight
            : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: message['isMe'] ? SendmeColors.primary : SendmeColors.card,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message['text'],
            style: TextStyle(
              color: message['isMe'] ? Colors.white : SendmeColors.primary,
            ),
          ),
        ),
      );
    },
  );
}
