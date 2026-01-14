// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/action_card.dart';
import 'package:send_me/component/bottom_nav_bar.dart';
import 'package:send_me/component/task_type.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/available_task.dart';
import 'package:send_me/screens/tasker/screens/messages_page.dart';
import 'package:send_me/screens/tasker/screens/my_earning_page.dart';
import 'package:send_me/screens/tasker/screens/task_history.dart';
import 'package:send_me/screens/tasker/screens/tasker_explore_page.dart';
import 'package:send_me/screens/tasker/screens/tasker_notis.dart';
import 'package:send_me/screens/tasker/screens/tasker_payment_page.dart';
import 'package:send_me/screens/tasker/screens/tasker_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskerHomePage extends StatefulWidget {
  const TaskerHomePage({super.key});

  @override
  State<TaskerHomePage> createState() => _TaskerHomePageState();
}

class _TaskerHomePageState extends State<TaskerHomePage> {
  int _currentIndex = 0;
  String? selectedTaskType;
  bool isAvailable = false;


  @override
  void initState() {
    super.initState();
    _loadAvailability();
  }

  Future<void> _loadAvailability() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isAvailable = prefs.getBool('tasker_available') ?? false;
    });
  }

  Future<void> _toggleAvailability() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isAvailable = !isAvailable;
    });
    await prefs.setBool('tasker_available', isAvailable);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      bottomNavigationBar: SendmeBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
body: IndexedStack(
  index: _currentIndex,
  children: [
    _homeContent(), // ← rebuilds when setState runs
    const TaskerExplorePage(),
    const TaskerMessagesPage(),
    const TaskerProfilePage(),
  ],
),    );
  }

  // HOME TAB CONTENT ONLY
  Widget _homeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'welcome back,',
                      style: TextStyle(
                        fontSize: 16,
                        color: SendmeColors.textMuted,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Anthony 👍',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: SendmeColors.primary,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TaskerNotificationPage(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.notifications_none,
                    color: SendmeColors.primary,
                    size: 28,
                  ),
                ),
              ],
            ),

            Divider(color: Colors.grey.shade300),
            const SizedBox(height: 22),

            // AVAILABILITY
            GestureDetector(
              onTap: _toggleAvailability,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: SendmeColors.sendmeGradient,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: SendmeColors.primary.withOpacity(0.12),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'availability',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          isAvailable
                              ? 'available for tasks'
                              : 'currently offline',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      isAvailable ? Icons.toggle_on : Icons.toggle_off,
                      color: isAvailable ? Colors.white : Colors.white70,
                      size: 42,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // QUICK ACTIONS
            const Text(
              'quick actions',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: SendmeColors.primary,
              ),
            ),
            const SizedBox(height: 14),

            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ActionCard(
                  title: 'available tasks',
                  subtitle: isAvailable
                      ? 'find nearby jobs'
                      : 'go online to see tasks',
                  icon: Icons.assignment_outlined,
                  gradient: SendmeColors.sendmeGradient,
                  onTap: () {
                    if (!isAvailable) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'you’re offline. turn on availability to see tasks',
                          ),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AvailableTasksPage(),
                      ),
                    );
                  },
                ),

                ActionCard(
                  title: 'earnings',
                  subtitle: 'today & total',
                  icon: Icons.account_balance_wallet_outlined,
                  gradient: SendmeColors.sendmeGradient,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TaskerEarningPage(),
                      ),
                    );
                  },
                ),
                ActionCard(
                  title: 'task history',
                  subtitle: 'completed jobs',
                  icon: Icons.history,
                  gradient: SendmeColors.sendmeGradient,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TaskerTaskHistoryPage(),
                      ),
                    );
                  },
                ),
                ActionCard(
                  title: 'payments',
                  subtitle: 'withdraw & methods',
                  icon: Icons.payment_outlined,
                  gradient: SendmeColors.sendmeGradient,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TaskerPaymentPage(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 32),

            // CATEGORIES
            const Text(
              'task categories',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: SendmeColors.primary,
              ),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                TaskTypeButton(
                  icon: Icons.delivery_dining,
                  label: 'delivery',
                  isSelected: selectedTaskType == 'delivery',
                  onTap: () => setState(() => selectedTaskType = 'delivery'),
                ),
                TaskTypeButton(
                  icon: Icons.shopping_bag_outlined,
                  label: 'shopping',
                  isSelected: selectedTaskType == 'shopping',
                  onTap: () => setState(() => selectedTaskType = 'shopping'),
                ),
                TaskTypeButton(
                  icon: Icons.cleaning_services_outlined,
                  label: 'cleaning',
                  isSelected: selectedTaskType == 'cleaning',
                  onTap: () => setState(() => selectedTaskType = 'cleaning'),
                ),
                TaskTypeButton(
                  icon: Icons.build_outlined,
                  label: 'repairs',
                  isSelected: selectedTaskType == 'repairs',
                  onTap: () => setState(() => selectedTaskType = 'repairs'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
