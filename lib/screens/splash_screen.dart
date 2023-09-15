import 'dart:async';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

import '../utils/app_colors.dart';
import 'main_layout_screen.dart';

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
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/logo/MERKATO_LOGO_DESIGN_svg_01.svg",
                height: 200,
                width: 300,
                colorFilter: const ColorFilter.mode(AppColors.card, BlendMode.srcIn),
              ),
              //   Image.asset("assets/images/MERKATO_LOGO_DESIGN_1_01.png",
              // width: 200,
              //   height: 200,
              //   ),
          AnimatedTextKit(
            animatedTexts: [
              TypewriterAnimatedText(
                'Reinventing the wheel',
                textStyle: const TextStyle(
                  fontSize: 20.0,
                  color: Colors.white
                ),
                speed: const Duration(milliseconds: 200),
              ),
              TypewriterAnimatedText(
                'Digital Merkato',
                textStyle: const TextStyle(
                    fontSize: 20.0,
                    color: Colors.white,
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
