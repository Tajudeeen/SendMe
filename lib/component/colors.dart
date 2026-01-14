import 'package:flutter/material.dart';

class SendmeColors {
  static const Color primary = Color(0xFF111111);
  static const Color accent = Color(0xFFFFC107);
  static const Color bg = Color(0xFFF8F8F8);
  static const Color card = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF6B6B6B);
  static const Gradient sendmeGradient = LinearGradient(
    colors: [
      Color(0xFF1E88E5), // blue
      Color(0xFF43A047), // green
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
