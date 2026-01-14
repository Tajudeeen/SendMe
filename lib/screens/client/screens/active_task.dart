import 'package:flutter/material.dart';
import 'package:send_me/screens/client/widgets/active_task_card.dart';

class ActiveTask {
  final String title;
  final String category;
  final String status;
  final double budget;
  final String taskerName;
  final DateTime createdAt;

  ActiveTask({
    required this.title,
    required this.category,
    required this.status,
    required this.budget,
    required this.taskerName,
    required this.createdAt,
  });
}

List<ActiveTask> _mockTasks() {
  return [
    ActiveTask(
      title: "Fix my leaking sink",
      category: "Plumbing",
      status: "In Progress",
      budget: 75000.0,
      taskerName: "John Doe",
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    ActiveTask(
      title: "Assemble IKEA furniture",
      category: "Furniture Assembly",
      status: "Pending",
      budget: 50000.0,
      taskerName: "Jane Smith",
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    ),
    ActiveTask(
      title: "Relocation help needed",
      category: "Moving",
      status: "completed",
      budget: 20000.0,
      taskerName: "Jane Samson",
      createdAt: DateTime.now().subtract(const Duration(days: 2, hours: 6)),
    ),
    ActiveTask(
      title: "renovate my kitchen",
      category: "Home Improvement",
      status: "Pending",
      budget: 50000.0,
      taskerName: "Jane Smith",
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
    ),
  ];
}

class ClientActiveTasksPage extends StatelessWidget {
  const ClientActiveTasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = _mockTasks();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Active Tasks"),
        centerTitle: true,
        elevation: 0,
      ),
      body: tasks.isEmpty
          ? const _EmptyState()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: tasks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return ActiveTaskCard(task: tasks[index]);
              },
            ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox, size: 64, color: Colors.grey),
          const SizedBox(height: 12),
          const Text(
            'No active tasks',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
