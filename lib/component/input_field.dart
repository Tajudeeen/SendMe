import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

Widget InputField({
  required TextEditingController controller,
  required String label,
  bool isPassword = false,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: SendmeColors.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}