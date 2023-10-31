import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:page_transition/page_transition.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        splashIconSize: 350.sp,
        splash: Image.asset(
          Assets.imagesLogo2,
          fit: BoxFit.fill,
        ),
        animationDuration: const Duration(microseconds: 1500),
        nextScreen: const MainLayoutScreen(),
        splashTransition: SplashTransition.fadeTransition,
        pageTransitionType: PageTransitionType.bottomToTop);
  }
}