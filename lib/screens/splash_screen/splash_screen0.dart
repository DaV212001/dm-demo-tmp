import 'dart:async';

import 'package:e_commerce/screens/splash_screen/splash_screen1.dart';
import 'package:flutter/material.dart';

class SplashScreen0 extends StatefulWidget {
  const SplashScreen0({super.key});

  @override
  State<SplashScreen0> createState() => _SplashScreen0State();
}

class _SplashScreen0State extends State<SplashScreen0> {

  @override
  void initState(){
    Timer(const Duration(seconds:5),(){
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => const SplashScreen1()));
    });
  }
  @override
  Widget build(BuildContext context) {

      return Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/splash_screens/splash_screen0.png"),
                fit: BoxFit.cover)
        ),
        child: const Scaffold(
          backgroundColor: Colors.transparent,
        ),
      );


  }
}
