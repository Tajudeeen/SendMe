import 'package:flutter/material.dart';
import 'package:send_me/screens/intro_screen/intro_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:send_me/screens/role_switcher_page.dart';

class IntroPager extends StatefulWidget {
  const IntroPager({super.key});

  @override
  State<IntroPager> createState() => _IntroPagerState();
}

class _IntroPagerState extends State<IntroPager> {
  final PageController _controller = PageController();

  Future<void> _finishIntro() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('introSeen', true);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RoleSwitcherPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        children: [
          IntroPage(
            title: "Hire trusted taskers",
            description:
                "Post tasks and get them done quickly by verified taskers.",
            icon: Icons.person_search,
            buttonText: "Next",
            onTap: () => _controller.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            ),
          ),
          IntroPage(
            title: "Earn as a tasker",
            description:
                "Find nearby tasks, earn money, and grow your profile.",
            icon: Icons.handyman,
            buttonText: "Get Started",
            onTap: _finishIntro,
          ),
        ],
      ),
    );
  }
}
