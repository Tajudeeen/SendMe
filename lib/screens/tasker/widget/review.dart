import 'package:flutter/material.dart';
import 'package:send_me/screens/tasker/widget/cards.dart';
import 'package:send_me/screens/tasker/widget/review_tile.dart';

Widget reviewsPreview() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'recent reviews',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 12),
      card(
        child: Column(
          children: [
            ReviewTile(name: 'ade', comment: 'very fast and professional.'),
            const Divider(),
            ReviewTile(
              name: 'sarah',
              comment: 'communication was great. will hire again.',
            ),
          ],
        ),
      ),
    ],
  );
}
