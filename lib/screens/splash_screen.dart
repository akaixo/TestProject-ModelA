import 'package:flutter/material.dart';
import 'onboarding_pages/onboarding_page_01.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => OnBoardingPage01()),
            );
          },
          child: SizedBox(
            height: 100,
            width: 100,
            child: Image.asset('assets/images/logo.png'),
          ),
        ),
      ),
    );
  }
}
