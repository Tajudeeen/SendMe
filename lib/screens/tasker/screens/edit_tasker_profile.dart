// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class EditTaskerProfilePage extends StatefulWidget {
  const EditTaskerProfilePage({super.key});

  @override
  State<EditTaskerProfilePage> createState() => _EditTaskerProfilePageState();
}

class _EditTaskerProfilePageState extends State<EditTaskerProfilePage> {
  final nameController = TextEditingController(text: 'john doe');
  final phoneController = TextEditingController(text: '+234 812 000 0000');
  final bioController = TextEditingController(
    text: 'reliable tasker with 3+ years experience',
  );

  bool availableNow = true;

  final List<String> skills = [
    'house cleaning',
    'errand running',
    'delivery',
  ];

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        title: const Text(
          'edit profile',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: const Text(
              'save',
              style: TextStyle(
                color: SendmeColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('basic info'),
            _input(label: 'full name', controller: nameController),
            _input(
              label: 'phone number',
              controller: phoneController,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 20),

            _sectionTitle('about you'),
            TextField(
              controller: bioController,
              maxLines: 4,
              decoration: _decoration('short bio'),
            ),

            const SizedBox(height: 20),

            _sectionTitle('skills'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: skills
                  .map(
                    (skill) => Chip(
                      label: Text(skill),
                      deleteIcon: const Icon(Icons.close),
                      onDeleted: () {
                        setState(() => skills.remove(skill));
                      },
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 12),

            _addSkillButton(),

            const SizedBox(height: 24),

            _sectionTitle('availability'),
            SwitchListTile(
              value: availableNow,
              onChanged: (value) {
                setState(() => availableNow = value);
              },
              title: const Text('available for tasks'),
              activeColor: SendmeColors.primary,
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // helpers

  void _saveProfile() {
    // later: send to backend
    Navigator.pop(context);
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: SendmeColors.primary,
        ),
      ),
    );
  }

  Widget _input({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: _decoration(label),
      ),
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: SendmeColors.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _addSkillButton() {
    return GestureDetector(
      onTap: () {
        setState(() => skills.add('new skill'));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: SendmeColors.primary.withOpacity(0.3)),
        ),
        child: const Text(
          'add skill',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
