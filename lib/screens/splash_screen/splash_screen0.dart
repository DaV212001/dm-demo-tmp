import 'dart:async';

import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen0 extends StatefulWidget {
  const SplashScreen0({super.key});

  @override
  State<SplashScreen0> createState() => _SplashScreen0State();
}

var imageUrl = "assets/splash_screens/splash_screen0.png";
class _SplashScreen0State extends State<SplashScreen0> {

  void setImageTwo(){
    setState(() {

    });
  }
  void setImageThree(){
   setState(() {

   });
  }
  @override
  void initState(){
    Timer(const Duration(seconds:7),(){
      imageUrl = "assets/splash_screens/splash_screen1.png";
    });
    Timer(const Duration(seconds:14),(){
      imageUrl = "assets/splash_screens/splash_screen2.png";
    });
    Timer(const Duration(seconds:21),(){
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
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(imageUrl),
                fit: BoxFit.cover
            )
        ),
        child: const Scaffold(
          backgroundColor: Colors.transparent,
        ),
      );


  }
}
