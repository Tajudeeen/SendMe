// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class BecomeTaskerPage extends StatefulWidget {
  const BecomeTaskerPage({super.key});

  @override
  State<BecomeTaskerPage> createState() => _BecomeTaskerPageState();
}

class _BecomeTaskerPageState extends State<BecomeTaskerPage> {
  String taskType = 'onsite';
  bool acceptsUrgent = false;

  final List<String> selectedCategories = [];

  final List<Map<String, dynamic>> categories = [
    {'label': 'House Cleaning', 'icon': Icons.cleaning_services},
    {'label': 'Plumbing', 'icon': Icons.plumbing},
    {'label': 'Delivery', 'icon': Icons.delivery_dining},
    {'label': 'Typing', 'icon': Icons.keyboard},
    {'label': 'Electrician', 'icon': Icons.electrical_services},
    {'label': 'Other', 'icon': Icons.more_horiz},
  ];

  final Map<String, bool> qualities = {
    'responds quickly': false,
    'shows up on time': false,
    'communicates clearly': false,
    'finishes accepted tasks': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: SendmeColors.bg,
        title: const Text(
          'become a tasker',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: SendmeColors.primary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // hero
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: SendmeColors.sendmeGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Earn by helping people complete tasks — onsite or remote.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 28),

            TextField(
              decoration: InputDecoration(
                prefixIcon:
                    const Icon(Icons.search, color: SendmeColors.primary),
                labelText: 'search tasks...',
                labelStyle:
                    const TextStyle(color: SendmeColors.textMuted),
                filled: true,
                fillColor: SendmeColors.card,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 28),

            // task type
            _label('task type'),
            Row(
              children: [
                _typeChip(
                  label: 'onsite',
                  selected: taskType == 'onsite',
                  onTap: () => setState(() => taskType = 'onsite'),
                ),
                const SizedBox(width: 14),
                _typeChip(
                  label: 'remote',
                  selected: taskType == 'remote',
                  onTap: () => setState(() => taskType = 'remote'),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // categories
            _label('select categories'),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
              ),
              itemBuilder: (context, index) {
                final item = categories[index];
                final selected =
                    selectedCategories.contains(item['label']);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selected
                          ? selectedCategories.remove(item['label'])
                          : selectedCategories.add(item['label']);
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: selected ? SendmeColors.sendmeGradient : null,
                      color: selected ? null : SendmeColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: SendmeColors.primary.withOpacity(0.2),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item['icon'],
                          color: selected
                              ? Colors.white
                              : SendmeColors.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['label'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? Colors.white
                                : SendmeColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 28),

            // qualities
            _label('tasker qualities'),
            Column(
              children: qualities.keys.map((key) {
                return CheckboxListTile(
                  value: qualities[key],
                  activeColor: Colors.green,
                  title: Text(
                    key,
                    style:
                        const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  onChanged: (val) {
                    setState(() {
                      qualities[key] = val!;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 18),

            // urgency
            _label('availability'),
            SwitchListTile(
              value: acceptsUrgent,
              title: const Text('willing to take urgent tasks'),
              onChanged: (val) {
                setState(() {
                  acceptsUrgent = val;
                });
              },
            ),

            const SizedBox(height: 30),

            // submit
            GestureDetector(
              onTap: () {
                // submit logic later
              },
              child: Container(
                height: 56,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: SendmeColors.sendmeGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'activate tasker profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // helpers
  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: SendmeColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _typeChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 22),
        decoration: BoxDecoration(
          gradient: selected ? SendmeColors.sendmeGradient : null,
          color: selected ? null : SendmeColors.card,
          borderRadius: BorderRadius.circular(20),
          border:
              Border.all(color: SendmeColors.primary.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
