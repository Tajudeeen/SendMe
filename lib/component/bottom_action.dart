import 'package:flutter/material.dart';
import 'package:send_me/component/my_button.dart';

Widget bottomAction(BuildContext context) {
  return MyButton(
    text: 'post errand',
    onTap: () {
      Navigator.pop(context);
    },
  );
}
