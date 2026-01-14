import 'package:flutter/material.dart';
import 'package:send_me/component/section_text.dart';
import 'package:send_me/component/section_tile.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Policy"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle("Introduction"),
            SectionText(
              "Sendme respects your privacy and is committed to protecting your personal information. "
              "This Privacy Policy explains how we collect, use, and protect your data when you use the Sendme app.",
            ),

            SectionTitle("Information We Collect"),
            SectionText(
              "We may collect the following information:\n"
              "• Personal details such as name, phone number, and email address\n"
              "• Task-related information you provide\n"
              "• Location data (only when required to complete a task)\n"
              "• Usage and interaction data to improve our services",
            ),

            SectionTitle("How We Use Your Information"),
            SectionText(
              "Your information is used to:\n"
              "• Connect clients with taskers\n"
              "• Process tasks and payments\n"
              "• Communicate important updates\n"
              "• Improve app performance and user experience",
            ),

            SectionTitle("Data Sharing"),
            SectionText(
              "Sendme does not sell your personal data. "
              "Information may only be shared with trusted third parties when necessary to provide our services "
              "or when required by law.",
            ),

            SectionTitle("Data Security"),
            SectionText(
              "We implement reasonable security measures to protect your data. "
              "However, no method of transmission over the internet is 100% secure.",
            ),

            SectionTitle("Your Rights"),
            SectionText(
              "You have the right to:\n"
              "• Access your personal data\n"
              "• Request corrections or deletion\n"
              "• Withdraw consent where applicable",
            ),

            SectionTitle("Changes to This Policy"),
            SectionText(
              "We may update this Privacy Policy from time to time. "
              "Any changes will be reflected within the app.",
            ),

            SectionTitle("Contact Us"),
            SectionText(
              "If you have questions about this Privacy Policy, please contact us through the Sendme app.",
            ),

            SizedBox(height: 24),
            Center(
              child: Text(
                "Last updated: January 2026",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

