import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';

class TaskerVerificationPage extends StatefulWidget {
  const TaskerVerificationPage({super.key});

  @override
  State<TaskerVerificationPage> createState() => _TaskerVerificationPageState();
}

class _TaskerVerificationPageState extends State<TaskerVerificationPage> {
  String verificationStatus = 'not_verified';

  bool idUploaded = false;
  bool skillUploaded = false;
  bool addressUploaded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        centerTitle: true,
        title: const Text(
          'tasker verification',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _statusCard(),
            const SizedBox(height: 20),
            _uploadSection(
              title: 'government id',
              subtitle: 'national id, voter’s card, or passport',
              uploaded: idUploaded,
              onTap: () => setState(() => idUploaded = true),
            ),
            _uploadSection(
              title: 'skill proof',
              subtitle: 'certificate or work sample',
              uploaded: skillUploaded,
              onTap: () => setState(() => skillUploaded = true),
            ),
            _uploadSection(
              title: 'address verification',
              subtitle: 'utility bill or bank statement',
              uploaded: addressUploaded,
              onTap: () => setState(() => addressUploaded = true),
            ),
            const SizedBox(height: 30),
            _submitButton(),
          ],
        ),
      ),
    );
  }

  Widget _statusCard() {
    Color statusColor;
    String statusText;

    switch (verificationStatus) {
      case 'verified':
        statusColor = Colors.green;
        statusText = 'Verified';
        break;
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'Pending Review';
        break;
      default:
        statusColor = Colors.red;
        statusText = 'Not Verified';
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.verified, color: statusColor),
          const SizedBox(width: 12),
          Text(
            'Verification Status: $statusText',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: SendmeColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _uploadSection({
    required String title,
    required String subtitle,
    required bool uploaded,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: SendmeColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(color: SendmeColors.textMuted, fontSize: 12),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: onTap,
            child: Text(uploaded ? 'Uploaded' : 'Upload'),
          ),
        ],
      ),
    );
  }

  Widget _submitButton() {
    bool allUploaded = idUploaded && skillUploaded && addressUploaded;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: allUploaded
            ? () {
                setState(() {
                  verificationStatus = 'pending';
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Documents submitted for review.'),
                  ),
                );
              }
            : null,
        child: const Text('Submit for Verification'),
      ),
    );
  }
}
