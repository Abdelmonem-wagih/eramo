import 'package:flutter/material.dart';

import '../home/home_screen.dart';

/// Plain-Dart splash screen (no package) shown right after Flutter's first
/// frame. Flutter's own asset loader (not a native OS image scaler) draws
/// the logo with [BoxFit.contain] at a fixed width, so it stays sharp
/// instead of being stretched/blurred like the native-splash image was.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/logo.png',
          width: 220,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
