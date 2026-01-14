// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class MapPlaceholder extends StatelessWidget {
  final double height;
  const MapPlaceholder({this.height = 200, super.key, required BoxDecoration decoration, required ClipRRect child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: SendmeColors.primary.withOpacity(0.2)),
      ),
      alignment: Alignment.center,
      child: const Icon(
        Icons.map_outlined,
        size: 80,
        color: Colors.grey,
      ),
    );
  }
}
