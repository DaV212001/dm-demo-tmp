import 'dart:async';

import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

import '../utils/app_colors.dart';
import 'main_layout_screen.dart';
//
// simple_animations: ^5.0.2
// supercharged: ^2.1.1
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    Timer(const Duration(seconds:12),(){
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => const MainLayoutScreen()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.wallet,
                size: 100,
              ),
          AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                'Reinventing the wheel',
                textStyle: const TextStyle(
                  fontSize: 20.0,
                  color: AppColors.primary
                ),
                speed: const Duration(milliseconds: 200),
              ),
              TypewriterAnimatedText(
                'Digital Merkato',
                textStyle: const TextStyle(
                    fontSize: 20.0,
                    color: AppColors.primary,
                  fontWeight: FontWeight.bold
                ),
                speed: const Duration(milliseconds: 200),
              )
            ],
            totalRepeatCount: 1,
            displayFullTextOnTap: true,
            stopPauseOnTap: true,
          )
        ]),
      )
    );
  }
}
