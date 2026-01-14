// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/tasker/widget/earning_card.dart';

class TaskerEarningPage extends StatelessWidget {
  const TaskerEarningPage({super.key});

  final double dailyEarning = 2000.50;
  final double weeklyEarning = 25000.75;
  final double monthlyEarning = 100000.00;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        centerTitle: true,
        title: const Text(
          'earnings',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: SendmeColors.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _earningsOverview(),

            const SizedBox(height: 28),

            _sectionTitle('breakdown'),

            const SizedBox(height: 14),

            earningCard(
              title: 'today',
              amount: dailyEarning,
              icon: Icons.today_outlined,
              color: SendmeColors.primary,
            ),
            const SizedBox(height: 14),

            earningCard(
              title: 'this week',
              amount: weeklyEarning,
              icon: Icons.date_range_outlined,
              color: SendmeColors.primary,
            ),
            const SizedBox(height: 14),

            earningCard(
              title: 'this month',
              amount: monthlyEarning,
              icon: Icons.calendar_month_outlined,
              color: SendmeColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────── widgets ─────────────────

  Widget _earningsOverview() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: SendmeColors.sendmeGradient,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'total earned',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            '₦127,000.25',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: const [
              Icon(Icons.trending_up, color: Colors.white, size: 20),
              SizedBox(width: 6),
              Text(
                'earning steady this week',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: SendmeColors.primary,
      ),
    );
  }
}
