import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/input_field.dart';
import 'package:send_me/component/my_button.dart';
import 'package:send_me/screens/client/screens/client_homepage.dart';
import 'package:send_me/screens/forgot_passwor_page.dart';
import 'package:send_me/screens/tasker/screens/tasker_homepage.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AuthMode { login, register }

class RegisterOrLoginScreen extends StatefulWidget {
  const RegisterOrLoginScreen({super.key});

  @override
  State<RegisterOrLoginScreen> createState() => _AuthPageState();
}

class _AuthPageState extends State<RegisterOrLoginScreen> {
  AuthMode _mode = AuthMode.login;

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    nameCtrl.dispose();
    super.dispose();
  }

  bool get isLogin => _mode == AuthMode.login;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SendmeColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              Text(
                isLogin ? 'welcome back' : 'create account',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: SendmeColors.primary,
                ),
              ),

              const SizedBox(height: 8),
              Text(
                isLogin
                    ? 'log in to continue'
                    : 'sign up to start sending & earning',
                style: const TextStyle(color: SendmeColors.textMuted),
              ),

              const SizedBox(height: 28),

              if (!isLogin)
                InputField(controller: nameCtrl, label: 'full name'),

              InputField(controller: emailCtrl, label: 'email address'),

              InputField(
                controller: passwordCtrl,
                label: 'password',
                isPassword: true,
              ),

              if (!isLogin)
                InputField(
                  controller: confirmPasswordCtrl,
                  label: 'confirm password',
                  isPassword: true,
                ),

              if (isLogin)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _forgotPassword,
                    child: const Text(
                      'forgot password?',
                      style: TextStyle(
                        color: SendmeColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 28),

              Row(
                children: [
                  _socialButton(
                    icon: Icons.apple,
                    label: 'apple',
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _socialButton(
                    icon: Icons.g_mobiledata,
                    label: 'google',
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 28),

              MyButton(
                onTap: _submit,
                text: isLogin ? 'log in' : 'create account',
              ),

              const SizedBox(height: 16),

              Center(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _mode = isLogin ? AuthMode.register : AuthMode.login;
                    });
                  },
                  child: Text(
                    isLogin
                        ? 'don’t have an account? sign up'
                        : 'already have an account? log in',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: OutlinedButton.icon(
        icon: Icon(icon, size: 20),
        label: Text(label, textAlign: TextAlign.center),
        style: OutlinedButton.styleFrom(
          foregroundColor: SendmeColors.primary,
          side: const BorderSide(color: SendmeColors.primary),
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
      ),
    );
  }

  void _forgotPassword() {
    // Implement forgot password flow
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ForgotPasswordPage()),
    );
  }

  Future<void> _submit() async {
    final prefs = await SharedPreferences.getInstance();
    final role = prefs.getString('userRole');

    if (!mounted) return;

    if (role == 'tasker') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const TaskerHomePage()),
      );
    } else if (role == 'client') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ClientHomePage()),
      );
    } else {
      // fallback safety
      Navigator.pop(context);
    }
  }
}
