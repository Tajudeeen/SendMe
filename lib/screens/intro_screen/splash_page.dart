import 'package:flutter/material.dart';
import 'package:send_me/screens/client/screens/client_homepage.dart';
import 'package:send_me/screens/intro_screen/intropager.dart';
import 'package:send_me/screens/role_switcher_page.dart';
import 'package:send_me/screens/tasker/screens/tasker_homepage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _decideNextPage();
  }

  Future<void> _decideNextPage() async {
  final prefs = await SharedPreferences.getInstance();

  final introSeen = prefs.getBool('introSeen') ?? false;
  final role = prefs.getString('userRole');

  await Future.delayed(const Duration(seconds: 2));

  if (!mounted) return;

  if (!introSeen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const IntroPager()),
    );
    return;
  }

  if (role == null) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RoleSwitcherPage()),
    );
  } else if (role == 'client') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const ClientHomePage()),
    );
  } else if (role == 'tasker') {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const TaskerHomePage()),
    );
  } else {
    // Fallback to role selection if role is unrecognized
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RoleSwitcherPage()),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset("lib/assets/logo.png"),

      ),
    );
  }
}
