import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/screens/tasks_detail_page.dart';

class TaskerExplorePage extends StatelessWidget {
  const TaskerExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        title: const Text(
          'jobs nearby',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune, color: SendmeColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          _earningsHeader(),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              itemCount: 6,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return _jobTile(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _earningsHeader() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: SendmeColors.sendmeGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: const [
          Icon(Icons.trending_up, color: Colors.white),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'you are online • high demand right now',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _jobTile(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TaskDetailPage(
              title: 'Package Delivery',
              pay: 3500,
              distanceKm: 2.5,
              estimatedTime: '25 mins',
              urgency: 'Urgent',
              description:
                  'Pick up a small parcel from 123 Main Street and deliver it to 456 Market Avenue. Ensure timely delivery as the package is fragile.',
              pickupAddress: '123 Main Street, Lagos',
              dropoffAddress: '456 Market Avenue, Lagos',
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: SendmeColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black.withOpacity(0.05)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _amountTag(),
            const SizedBox(width: 12),
            Expanded(child: _jobInfo()),
            _urgencyBadge(),
          ],
        ),
      ),
    );
  }

  Widget _amountTag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: SendmeColors.accent.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Text(
        '₦3,500',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: SendmeColors.primary,
        ),
      ),
    );
  }

  Widget _jobInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'delivery task',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        SizedBox(height: 4),
        Text(
          '2km away • est. 20 mins',
          style: TextStyle(fontSize: 13, color: SendmeColors.textMuted),
        ),
      ],
    );
  }

  Widget _urgencyBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'urgent',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.red,
        ),
      ),
    );
  }
}
