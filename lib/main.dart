import 'package:e_commerce/screens/splash_screen/splash_screen0.dart';
import 'package:flutter/material.dart';

void main() =>
    runApp(MaterialApp(
        initialRoute: '/',
        routes: {
          '/': (context) =>const SplashScreen0(),
        }
    ));