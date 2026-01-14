import 'package:flutter/material.dart';
import 'package:send_me/component/role_card.dart';
import 'package:send_me/screens/register_or_login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RoleSwitcherPage extends StatefulWidget {
  const RoleSwitcherPage({super.key});

  @override
  State<RoleSwitcherPage> createState() => _RoleSwitcherPageState();
}

class _RoleSwitcherPageState extends State<RoleSwitcherPage> {
  String? selectedRole; // 'client' or 'tasker'

  Future<void> _continue() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userRole', selectedRole!);

    if (!mounted) return;

    if (selectedRole == 'client') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RegisterOrLoginScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RegisterOrLoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RoleCard(
                  title: "I am a client",
                  subtitle: "Post tasks and hire taskers",
                  selected: selectedRole == 'client',
                  onTap: () => setState(() => selectedRole = 'client'),
                ),
                const SizedBox(height: 16),
                RoleCard(
                  title: "I am a tasker",
                  subtitle: "Complete tasks and earn",
                  selected: selectedRole == 'tasker',
                  onTap: () => setState(() => selectedRole = 'tasker'),
                ),

                const SizedBox(height: 50),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: selectedRole == null ? null : _continue,
                    child: const Text("Continue"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
