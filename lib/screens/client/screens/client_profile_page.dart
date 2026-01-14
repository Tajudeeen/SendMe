// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/my_button.dart';
import 'package:send_me/screens/client/screens/edit_client_page.dart';
import 'package:send_me/screens/client/screens/task_history.dart';
import 'package:send_me/screens/client/screens/client_wallet.dart';
import 'package:send_me/screens/client/widgets/stat_item.dart';

class ClientProfilePage extends StatelessWidget {
  const ClientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: SendmeColors.bg,
        title: const Text(
          'profile',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: SendmeColors.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditClientProfilePage(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _profileHeader(),
            const SizedBox(height: 24),
            statsRow(),
            const SizedBox(height: 32),
            sectionTile('account'),
            cardGroup([
              menuTile(
                icon: Icons.wallet_outlined,
                title: 'wallet',
                subtitle: 'balance & transactions',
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
              menuTile(
                icon: Icons.history,
                title: 'task history',
                subtitle: 'completed & cancelled tasks',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TaskHistoryPage(tasks: []),
                    ),
                  );
                },
              ),
            ]),
            const SizedBox(height: 28),
            sectionTile('contact information'),
            cardGroup([
              infoTile(
                icon: Icons.email_outlined,
                label: 'email',
                value: 'clemson@gmail.com',
              ),
              infoTile(
                icon: Icons.phone_outlined,
                label: 'phone',
                value: '+234 812 345 6789',
              ),
              infoTile(
                icon: Icons.location_on_outlined,
                label: 'location',
                value: 'abuja, nigeria',
              ),
            ]),
            const SizedBox(height: 28),
            sectionTile('preferences'),
            cardGroup([
              menuTile(
                icon: Icons.notifications_outlined,
                title: 'notifications',
                subtitle: 'manage alerts',
                onTap: () {},
              ),
              menuTile(
                icon: Icons.lock_outline,
                title: 'security',
                subtitle: 'password & privacy',
                onTap: () {},
              ),
            ]),
            const SizedBox(height: 36),
            MyButton(
              text: 'log out',
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ---------- UI PARTS ----------

  Widget _profileHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: SendmeColors.sendmeGradient,
        boxShadow: [
          BoxShadow(
            color: SendmeColors.primary.withOpacity(0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 38,
            backgroundImage: AssetImage('lib/assets/client.png'),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'clemson james',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'task creator',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: const [
                  Icon(Icons.star, size: 18, color: SendmeColors.accent),
                  SizedBox(width: 6),
                  Text(
                    '4.8 rating',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget statsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        StatItem(label: 'tasks', value: '42'),
        StatItem(label: 'spent', value: '₦250k'),
        StatItem(label: 'joined', value: '2024'),
      ],
    );
  }

  Widget sectionTile(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: SendmeColors.primary,
        ),
      ),
    );
  }

  Widget cardGroup(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: SendmeColors.card,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget menuTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: SendmeColors.accent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget infoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return ListTile(
      leading: Icon(icon, color: SendmeColors.accent),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(value),
    );
  }
}
