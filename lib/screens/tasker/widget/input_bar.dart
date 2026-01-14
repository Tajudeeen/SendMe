import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

Widget inputBar() {
  final TextEditingController controller = TextEditingController();
  final List<Map<String, dynamic>> messages = [
    {'text': 'hello, are you available?', 'isMe': false},
    {'text': 'yes, i am. what do you need?', 'isMe': true},
  ];

  void sendMessage() {
    final text = controller.text;
    if (text.isNotEmpty) {
      messages.add({'text': text, 'isMe': true});
      controller.clear();
    }
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 25.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Type a message',
                border: InputBorder.none,
                fillColor: SendmeColors.card,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, color: SendmeColors.primary),
            onPressed: sendMessage,
          ),
        ],
      ),
    ),
  );
}
