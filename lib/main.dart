import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:e_commerce/screens/splash_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  //this changes the status bar color
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppColors.primary,
  ));
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(initialRoute: '/', routes: {
    '/': (context) => const SplashScreen(),
    '/main': (context) => const MainLayoutScreen()
  }));
}
