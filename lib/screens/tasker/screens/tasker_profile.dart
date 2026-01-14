import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/screens/edit_tasker_profile.dart';
import 'package:send_me/screens/tasker/widget/about_section.dart';
import 'package:send_me/screens/tasker/widget/bottom_action.dart';
import 'package:send_me/screens/tasker/widget/hero_header.dart';
import 'package:send_me/screens/tasker/widget/review.dart';
import 'package:send_me/screens/tasker/widget/skill_section.dart';
import 'package:send_me/screens/tasker/widget/stats_row.dart';

class TaskerProfilePage extends StatelessWidget {
  const TaskerProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        title: const Text(
          'tasker profile',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: SendmeColors.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditTaskerProfilePage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
        child: ListView(
          children: [
            heroHeader(),
            const SizedBox(height: 24),
            statsRow(),
            const SizedBox(height: 28),
            skillsSection(),
            const SizedBox(height: 24),
            aboutSection(),
            const SizedBox(height: 24),
            reviewsPreview(),
          ],
        ),
      ),
      bottomNavigationBar: bottomAction(context),
    );
  }
}
