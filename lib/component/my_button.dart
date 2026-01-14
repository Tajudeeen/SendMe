import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class MyButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String text;
  final IconData? icon;

  const MyButton({super.key, this.onTap, this.icon, required this.text});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Flexible(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Container(
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: SendmeColors.sendmeGradient,
            ),
            child: Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}