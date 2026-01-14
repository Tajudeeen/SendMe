import 'package:flutter/material.dart';
import 'package:send_me/component/colors.dart';
import 'package:send_me/component/my_button.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _hideCurrent = true;
  bool _hideNew = true;
  bool _hideConfirm = true;

  void _submit() {
    final current = _currentController.text.trim();
    final newPass = _newController.text.trim();
    final confirm = _confirmController.text.trim();

    if (current.isEmpty || newPass.isEmpty || confirm.isEmpty) {
      _showMessage('all fields are required');
      return;
    }

    if (newPass.length < 6) {
      _showMessage('password must be at least 6 characters');
      return;
    }

    if (newPass != confirm) {
      _showMessage('passwords do not match');
      return;
    }

    // 🔗 backend logic goes here

    _showMessage('password changed successfully');
    _currentController.clear();
    _newController.clear();
    _confirmController.clear();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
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
          'change password',
          style: TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _passwordField(
              label: 'current password',
              controller: _currentController,
              obscure: _hideCurrent,
              onToggle: () => setState(() => _hideCurrent = !_hideCurrent),
            ),

            const SizedBox(height: 16),

            _passwordField(
              label: 'new password',
              controller: _newController,
              obscure: _hideNew,
              onToggle: () => setState(() => _hideNew = !_hideNew),
            ),

            const SizedBox(height: 16),

            _passwordField(
              label: 'confirm new password',
              controller: _confirmController,
              obscure: _hideConfirm,
              onToggle: () => setState(() => _hideConfirm = !_hideConfirm),
            ),

            const SizedBox(height: 30),

            MyButton(text: 'change password', onTap: _submit),
          ],
        ),
      ),
    );
  }

  Widget _passwordField({
    required String label,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: SendmeColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            filled: true,
            fillColor: SendmeColors.card,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: SendmeColors.primary,
              ),
              onPressed: onToggle,
            ),
          ),
        ),
      ],
    );
  }
}
