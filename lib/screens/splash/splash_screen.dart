import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../main_layout_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      body: Stack(
        children: [
          // PageView with full-screen background images
          PageView(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            children: [
              Image.asset('assets/images/splash_screens/splash_screen0.png', fit: BoxFit.cover),

              Image.asset('assets/images/splash_screens/splash_screen1.png', fit: BoxFit.cover),

              Image.asset('assets/images/splash_screens/splash_screen2.png', fit: BoxFit.cover),
            ],
          ),

          // Next and previous buttons
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Previous button
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () {
                    if (_currentPage > 0) {
                      _pageController.animateToPage(_currentPage - 1,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut);
                    }
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) => _buildControllerDot(index)),
                ),
                Visibility(
                  visible: _currentPage == 2,
                    child: ElevatedButton(
                      child: Text(tr("shop")),
                      onPressed: (){
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    MainLayoutScreen()));
                      },
                    ),
                 replacement: IconButton(
                   icon: const Icon(Icons.arrow_forward_ios),
                   onPressed: () {
                     if (_currentPage < 2) {
                       _pageController.animateToPage(_currentPage + 1,
                           duration: const Duration(milliseconds: 300),
                           curve: Curves.easeInOut);
                     }
                   },
                 ),)
              ],
            ),
          ),


        ],
      ),
    );
  }

  Widget _buildControllerDot(int index) {
    ThemeData theme = Theme.of(context);
    final isActive = index == _currentPage;
    final color = isActive ? theme.primaryColor : theme.colorScheme.inversePrimary;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
