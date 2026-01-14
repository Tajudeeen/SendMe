import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/task_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AvailableTasksPage extends StatefulWidget {
  const AvailableTasksPage({super.key});

  @override
  State<AvailableTasksPage> createState() => _AvailableTasksPageState();
}

class _AvailableTasksPageState extends State<AvailableTasksPage> {
  @override
  void initState() {
    super.initState();
    _checkAvailability();
  }

  Future<void> _checkAvailability() async {
    final prefs = await SharedPreferences.getInstance();
    final isAvailable = prefs.getBool('tasker_available') ?? false;

    if (!isAvailable) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('you must be available to view tasks')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        title: const Text('Available Tasks'),
        elevation: 0,
        centerTitle: true,
        backgroundColor: SendmeColors.bg,
        foregroundColor: SendmeColors.primary,
      ),
      body: Column(
        children: [
          // Gradient header with padding & spacing
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: const BoxDecoration(
              gradient: SendmeColors.sendmeGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(22),
                bottomRight: Radius.circular(22),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Pick a task',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Start earning today',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          // task list with padding
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              itemCount: _tasks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return TaskCard(
                  title: task['title']!,
                  location: task['location']!,
                  price: task['price']!,
                  type: task['type']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  final List<Map<String, String>> _tasks = const [
    {
      'title': 'Grocery Pickup',
      'location': 'Ikeja, Lagos',
      'price': '₦3,000',
      'type': 'Errand',
    },
    {
      'title': 'Deliver Documents',
      'location': 'Yaba, Lagos',
      'price': '₦2,000',
      'type': 'Delivery',
    },
    {
      'title': 'Laundry Pickup',
      'location': 'Surulere',
      'price': '₦2,500',
      'type': 'Home Help',
    },
    {
      'title': 'Buy Medicine',
      'location': 'Lekki Phase 1',
      'price': '₦3,500',
      'type': 'Urgent',
    },
    {
      'title': 'Car Wash',
      'location': 'Ajah',
      'price': '₦4,000',
      'type': 'Outdoor',
    },
  ];
}
