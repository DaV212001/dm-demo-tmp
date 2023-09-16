import 'dart:async';

import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen2 extends StatefulWidget {
  const SplashScreen2({super.key});

  @override
  State<SplashScreen2> createState() => _SplashScreen2State();
}

class _SplashScreen2State extends State<SplashScreen2> {

  @override
  void initState(){
    Timer(const Duration(seconds:5),(){
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => const MainLayoutScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/splash_screens/splash_screen2.png"),
              fit: BoxFit.cover)
      ),

    );
  }
}
