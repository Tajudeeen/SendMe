import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/widget/chat_list.dart';
import 'package:send_me/screens/tasker/widget/input_bar.dart';

class TaskerChatPage extends StatefulWidget {
  final String userName;

  const TaskerChatPage({super.key, required this.userName});

  @override
  State<TaskerChatPage> createState() => _TaskerChatPageState();
}

class _TaskerChatPageState extends State<TaskerChatPage> {

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        title: Text(
          widget.userName,
          style: const TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(child: chatList()),
          inputBar(),
        ],
      ),
    );
  }

  

  
}
