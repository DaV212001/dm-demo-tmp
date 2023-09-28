import 'dart:async';

import 'package:e_commerce/screens/cart/cart_screen.dart';
import 'package:e_commerce/screens/category/category_screen.dart';
import 'package:e_commerce/screens/home/home_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart.dart';
import '../models/user.dart';
import 'user/post_login_user_screen.dart';
import 'user/pre_login_user_screen.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

var isLoggedIn = false;
var finalEmail;

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  var y = false;
  int _currentIndex = 0;
  User user = User();

  Future getValidationData() async {
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var obtainedEmail = shared.getString('email');
    setState(() {
      if (obtainedEmail == null) {
        isLoggedIn = false;
        print("isLoggedIn ${isLoggedIn}");
      } else {
        isLoggedIn = true;
        print("isLoggedIn ${isLoggedIn}");
      }
    });
  }

  @override
  void initState() {
    // getData();
    getValidationData();
    Cart.getCartItems();
    super.initState();
  }

  final loggedInScreens = [
    const HomeScreen(), //Home Page
    const CategoryScreen(), //Category Page
    const CartScreen(), //Cart Page
    PostLoginUserScreen()
  ];
  final loggedOutScreens = [
    const HomeScreen(), //Home Page
    const CategoryScreen(), //Category Page
    const CartScreen(), //Cart Page
    const PreLoginUserScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: isLoggedIn == true
              ? loggedInScreens[_currentIndex]
              : loggedOutScreens[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 10,
        currentIndex: _currentIndex,
        showSelectedLabels: true,
        selectedFontSize: 15,
        selectedItemColor: AppColors.primary,
        unselectedLabelStyle: const TextStyle(color: AppColors.greyDarker),
        unselectedIconTheme: const IconThemeData(color: AppColors.greyDarker),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'home'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'category'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'cart'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'profile'.tr(),
          )
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
