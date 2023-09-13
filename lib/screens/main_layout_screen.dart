import 'dart:async';

import 'package:e_commerce/screens/cart/cart_screen.dart';
import 'package:e_commerce/screens/category/category_screen.dart';
import 'package:e_commerce/screens/home/home_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';
import 'auth/login_screen.dart';
import 'auth/profile_pre_login_screen.dart';
import 'auth/user_detail.dart';

class MainLayoutScreen extends StatefulWidget {

  const MainLayoutScreen({super.key});
  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}
var isLoggedIn = false;
var finalEmail = null;
class _MainLayoutScreenState extends State<MainLayoutScreen> {
 var y = false;
  int _currentIndex = 0;
 User user = User();
 Future getValidationData() async{
   final SharedPreferences shared = await SharedPreferences.getInstance();
   var obtainedEmail = shared.getString('email');
   setState(() {
     finalEmail = obtainedEmail!;
   });
 }
 @override
 void initState() {
   // getData();
   getValidationData().whenComplete(() async{
     if(finalEmail==null){
       Timer(Duration(seconds: 2), () {
         isLoggedIn = false;
       });
     }else{
       Timer(Duration(seconds: 2),(){
         isLoggedIn = true;
       });
     }
   });
   super.initState();
 }
  final tabs = [
    const HomeScreen(), //Home Page
    CategoryScreen(), //Category Page
    const CartScreen(), //Cart Page
    Container(
      child: isLoggedIn == false || isLoggedIn == null? ProfilePreLoginScreen():UserDetails()
    )//Login Page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: tabs[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 10,
        currentIndex: _currentIndex,
        showSelectedLabels: true,
        selectedFontSize: 15,
        selectedItemColor: AppColors.primary,
        unselectedLabelStyle: const TextStyle(color: AppColors.greyDarker),
        unselectedIconTheme: const IconThemeData(color: AppColors.greyDarker),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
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
