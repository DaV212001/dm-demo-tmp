import 'package:e_commerce/screens/address/add_address_screen.dart';
import 'package:e_commerce/screens/address/address_screen.dart';
import 'package:e_commerce/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() =>
    runApp(MaterialApp(
        initialRoute: '/',
        routes: {
            '/': (context) =>const SplashScreen(),
        }
    ));