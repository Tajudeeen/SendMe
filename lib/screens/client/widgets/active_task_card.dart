import 'package:flutter/material.dart';
import 'package:send_me/component/status_chip.dart';
import 'package:send_me/screens/client/screens/active_task.dart';
import 'package:send_me/component/colors.dart';

class ActiveTaskCard extends StatelessWidget {
  final ActiveTask task;

  const ActiveTaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // title + status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                task.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              StatusChip(task.status),
            ],
          ),

          const SizedBox(height: 6),
          Text(
            task.category,
            style: TextStyle(color: SendmeColors.textMuted, fontSize: 13),
          ),

          const SizedBox(height: 12),

          // tasker + budget
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Tasker: ${task.taskerName}",
                style: const TextStyle(fontSize: 13),
              ),
              Text(
                "₦${task.budget.toStringAsFixed(0)}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // actions
          Row(
            children: [
              ActionButton(label: "View", onTap: () {}),
              const SizedBox(width: 10),
              ActionButton(label: "Chat", onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const ActionButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        backgroundColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(label, style: const TextStyle(fontSize: 13)),
    );
  }
}
