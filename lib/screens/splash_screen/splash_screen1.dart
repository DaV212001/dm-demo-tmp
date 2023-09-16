import 'dart:async';

import 'package:e_commerce/screens/splash_screen/splash_screen2.dart';
import 'package:flutter/material.dart';

class SplashScreen1 extends StatefulWidget {
  const SplashScreen1({super.key});
  @override
  State<SplashScreen1> createState() => _SplashScreen1State();
}

class _SplashScreen1State extends State<SplashScreen1> {

  @override
  void initState(){
    Timer(const Duration(seconds:5),(){
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => const SplashScreen2()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/splash_screens/splash_screen1.png"),
              fit: BoxFit.cover)
      ),

    );
  }
}
