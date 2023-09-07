import 'package:e_commerce/screens/main_layout.dart';
import 'package:flutter/material.dart';

void main() =>
    runApp(MaterialApp(
        initialRoute: '/',
        routes: {
          '/': (context) => const MainLayout(),
        }
    ));