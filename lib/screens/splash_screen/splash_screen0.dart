import 'dart:async';

import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen0 extends StatefulWidget {
  const SplashScreen0({super.key});

  @override
  State<SplashScreen0> createState() => _SplashScreen0State();
}

class _SplashScreen0State extends State<SplashScreen0> {
  var imageUrls = [
    "assets/splash_screens/splash_screen0.png",
    "assets/splash_screens/splash_screen1.png",
    "assets/splash_screens/splash_screen2.png",
  ];
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (currentIndex < imageUrls.length - 1) {
        setState(() {
          currentIndex++;
        });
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
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imageUrls[currentIndex]),
          fit: BoxFit.cover,
        ),
      ),
      child: const Scaffold(
        backgroundColor: Colors.transparent,
      ),
    );
  }
}
