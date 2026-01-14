import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/task_type.dart';
import 'package:send_me/component/action_card.dart';
import 'package:send_me/screens/client/screens/create_task_page.dart';
import 'package:send_me/screens/available_task.dart';

class ClientExplorePage extends StatefulWidget {
  const ClientExplorePage({super.key});

  @override
  State<ClientExplorePage> createState() => _ClientExplorePageState();
}

class _ClientExplorePageState extends State<ClientExplorePage> {
  String? selectedCategory;

  static const double horizontalPadding = 16;
  static const double sectionSpacing = 28;

  void _onCategoryTap(String category) {
    setState(() {
      // toggle off if tapping the same category
      if (selectedCategory == category) {
        selectedCategory = null;
      } else {
        selectedCategory = category;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        title: const Text(
          'Explore Services',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w700,
            fontSize: 22,
            letterSpacing: 0.3,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          horizontalPadding,
          horizontalPadding,
          horizontalPadding,
          32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _heroCTA(context),
            const SizedBox(height: sectionSpacing),
            _sectionTitle('Popular Categories'),
            const SizedBox(height: 14),
            _categories(),
            const SizedBox(height: sectionSpacing),
            _sectionTitle('Recommended for You'),
            const SizedBox(height: 14),
            _recommendations(context),
          ],
        ),
      ),
    );
  }

  Widget _heroCTA(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreateTaskPage()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: SendmeColors.sendmeGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: SendmeColors.primary.withOpacity(0.3),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: const [
            Expanded(
              child: Text(
                'Need help fast?\nPost a task in seconds',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ),
            Icon(Icons.add_circle_outline, color: Colors.white, size: 40),
          ],
        ),
      ),
    );
  }

  Widget _categories() {
    final categories = <Map<String, dynamic>>[
      {'icon': Icons.delivery_dining, 'label': 'delivery'},
      {'icon': Icons.shopping_bag_outlined, 'label': 'shopping'},
      {'icon': Icons.cleaning_services_outlined, 'label': 'cleaning'},
      {'icon': Icons.build_outlined, 'label': 'repairs'},
      {'icon': Icons.computer_outlined, 'label': 'tech'},
      {'icon': Icons.pets_outlined, 'label': 'pets'},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: categories.map((cat) {
        final label = cat['label'] as String;
        return TaskTypeButton(
          icon: cat['icon'] as IconData,
          label: label,
          isSelected: selectedCategory == label,
          onTap: () => _onCategoryTap(label),
        );
      }).toList(),
    );
  }

  Widget _recommendations(BuildContext context) {
    return Column(
      children: [
        ActionCard(
          title: 'Available Taskers',
          subtitle: 'Trusted & Nearby',
          icon: Icons.people_outline,
          gradient: SendmeColors.sendmeGradient,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AvailableTasksPage()),
            );
          },
        ),
        const SizedBox(height: 14),
        ActionCard(
          title: 'Recently Completed Jobs',
          subtitle: 'See how others hire',
          icon: Icons.history,
          gradient: SendmeColors.sendmeGradient,
          onTap: () {
            // Add action or screen
          },
        ),
      ],
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: SendmeColors.primary,
        letterSpacing: 0.15,
      ),
    );
  }
}
