import 'dart:async';

import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var imageUrls = [
    "assets/splash_screens/splash_screen0.png",
    "assets/splash_screens/splash_screen1.png",
    "assets/splash_screens/splash_screen2.png",
  ];
  int currentIndex = 0;

  late Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 3), (Timer t) {
      setState(() {
        if (currentIndex < imageUrls.length - 1) {
          currentIndex++;
        } else {
          timer.cancel();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const MainLayoutScreen(),
            ),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: AnimatedSwitcher(
        duration: const Duration(seconds: 1),
        child: FadeTransition(
          key: ValueKey<int>(currentIndex),
          opacity: const AlwaysStoppedAnimation<double>(1.0),
          child: Image.asset(
            imageUrls[currentIndex],
            key: ValueKey<int>(currentIndex),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
