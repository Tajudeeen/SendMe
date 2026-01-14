import 'package:flutter/material.dart';
import 'package:send_me/component/section_text.dart';
import 'package:send_me/component/section_tile.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Terms of Service")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SectionTitle("Acceptance of Terms"),
            SectionText(
              "By accessing or using the Sendme app, you agree to be bound by these Terms of Service. "
              "If you do not agree with any part of these terms, please do not use the app.",
            ),

            SectionTitle("Description of Service"),
            SectionText(
              "Sendme is a platform that connects clients with independent taskers to complete everyday tasks. "
              "Sendme does not directly perform tasks and is not responsible for the actions of users.",
            ),

            SectionTitle("User Eligibility"),
            SectionText(
              "You must be at least 18 years old to use Sendme. "
              "By using the app, you confirm that you meet this requirement.",
            ),

            SectionTitle("User Responsibilities"),
            SectionText(
              "Users agree to:\n"
              "• Provide accurate and truthful information\n"
              "• Use Sendme only for lawful purposes\n"
              "• Respect other users on the platform\n"
              "• Not misuse or abuse the service",
            ),

            SectionTitle("Tasks & Payments"),
            SectionText(
              "Clients are responsible for clearly describing tasks and agreeing on payments. "
              "Taskers are responsible for completing tasks as agreed. "
              "Sendme may facilitate payments but is not responsible for disputes between users.",
            ),

            SectionTitle("Cancellations & Disputes"),
            SectionText(
              "Either party may cancel a task subject to Sendme’s cancellation policy. "
              "Disputes should be resolved amicably between users, with Sendme providing support where possible.",
            ),

            SectionTitle("Account Suspension"),
            SectionText(
              "Sendme reserves the right to suspend or terminate accounts that violate these terms, "
              "engage in fraudulent activity, or harm other users or the platform.",
            ),

            SectionTitle("Limitation of Liability"),
            SectionText(
              "Sendme is not liable for any direct, indirect, or incidental damages arising from the use of the app. "
              "All services are provided on an 'as-is' basis.",
            ),

            SectionTitle("Changes to Terms"),
            SectionText(
              "Sendme may update these Terms of Service at any time. "
              "Continued use of the app after updates constitutes acceptance of the new terms.",
            ),

            SectionTitle("Contact Us"),
            SectionText(
              "If you have questions regarding these Terms of Service, please contact Sendme through the app.",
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
