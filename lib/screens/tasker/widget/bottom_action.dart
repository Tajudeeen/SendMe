import 'package:flutter/material.dart';
import 'package:send_me/component/my_button.dart';
import 'package:send_me/screens/tasker/screens/setup_client_profile.dart';

Widget bottomAction(BuildContext context) {
  return SafeArea(
    child: Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: MyButton(
        text: 'Create task',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SetupClientProfilePage()),
          );
        },
      ),
    ),
  );
}
