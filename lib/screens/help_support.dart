import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class HelpAndSupportPage extends StatelessWidget {
  const HelpAndSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Help & Support"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _HelpIntro(),
          SizedBox(height: 20),
          _QuickActions(),
          SizedBox(height: 28),
          _FAQSection(),
          SizedBox(height: 28),
          _ContactSupport(),
        ],
      ),
    );
  }
}
class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ActionCard(
          icon: Icons.report_problem,
          title: "Report an issue",
          onTap: () {},
        ),
        const SizedBox(width: 12),
        _ActionCard(
          icon: Icons.chat,
          title: "Live chat",
          onTap: () {},
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, size: 28, color: SendmeColors.accent),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HelpIntro extends StatelessWidget {
  const _HelpIntro();

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Need assistance? We're here to help! Explore our resources or reach out to our support team for prompt assistance.",
      style: TextStyle(fontSize: 16),
    );
  }
}

class _FAQSection extends StatelessWidget {
  const _FAQSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Frequently Asked Questions",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: SendmeColors.primary,
          ),
        ),
        SizedBox(height: 12),
        _FAQItem(
          question: "How do I reset my password?",
          answer: "To reset your password, go to Settings > Change Password and follow the instructions.",
        ),
        _FAQItem(
          question: "How can I contact support?",
          answer: "You can contact support via the 'Contact Support' section below or through live chat.",
        ),
      ],
    );
  }
}

class _FAQItem extends StatelessWidget {
  final String question;
  final String answer;

  const _FAQItem({
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(answer),
        ],
      ),
    );
  }
}

class _ContactSupport extends StatelessWidget {
  const _ContactSupport();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Contact Support",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: SendmeColors.primary,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.email),
          label: const Text("Email Support"),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.phone),
          label: const Text("Call Support"),
        ),
      ],
    );
  }
}