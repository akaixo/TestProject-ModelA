import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_pages/onboarding_page_01.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 5), _navigateToNextPage);
  }

  void _navigateToNextPage() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnBoardingPage01()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                  child: SizedBox(
                    height: 100,
                    width: 100,
                    child: Image.asset('assets/images/logo.png'),
                  ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 200),
              child: CircularProgressIndicator(
                color: Colors.purple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}