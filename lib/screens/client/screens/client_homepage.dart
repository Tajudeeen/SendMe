// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/action_card.dart';
import 'package:send_me/component/bottom_nav_bar.dart';
import 'package:send_me/component/task_type.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/screens/available_task.dart';
import 'package:send_me/screens/client/screens/active_task.dart';
import 'package:send_me/screens/client/screens/client_explore_page.dart';
import 'package:send_me/screens/client/screens/client_messages_page.dart';
import 'package:send_me/screens/client/screens/client_profile_page.dart';
import 'package:send_me/screens/client/screens/client_wallet.dart';
import 'package:send_me/screens/client/screens/create_task_page.dart';
import 'package:send_me/screens/client/screens/notification.dart';
import 'package:send_me/screens/client/screens/task_history.dart';

class ClientHomePage extends StatefulWidget {
  const ClientHomePage({super.key});

  @override
  State<ClientHomePage> createState() => _ClientHomePageState();
}

class _ClientHomePageState extends State<ClientHomePage> {
  int _currentIndex = 0;
  String? selectedTaskType;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _homeContent(),
      const ClientExplorePage(),
      const ClientMessagesPage(),
      const ClientProfilePage(),
    ];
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
      body: IndexedStack(index: _currentIndex, children: _pages),
    );
  }

  // HOME TAB CONTENT ONLY
  Widget _homeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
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
                          builder: (_) => const ClientNotificationPage(),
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
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Divider(color: Colors.grey.shade300),
            ),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreateTaskPage()),
                );
              },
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
                  children: const [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'need help?',
                          style: TextStyle(color: Colors.white70),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'post a task in seconds',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.add_circle_outline,
                      color: Colors.white,
                      size: 42,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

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
                  title: 'Take up a task',
                  subtitle: 'browse available tasks',
                  icon: Icons.task_outlined,
                  gradient: SendmeColors.sendmeGradient,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AvailableTasksPage(),
                      ),
                    );
                  },
                ),
                ActionCard(
                  title: 'active tasks',
                  subtitle: 'in progress',
                  icon: Icons.assignment_outlined,
                  gradient: SendmeColors.sendmeGradient,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ClientActiveTasksPage(),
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
                        builder: (_) => const TaskHistoryPage(tasks: []),
                      ),
                    );
                  },
                ),
                ActionCard(
                  title: 'wallet',
                  subtitle: 'view balance & payments',
                  icon: Icons.wallet_outlined,
                  gradient: SendmeColors.sendmeGradient,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ClientWalletPage(
                          balance: 500000,
                          transactions: [],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'popular categories',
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

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
