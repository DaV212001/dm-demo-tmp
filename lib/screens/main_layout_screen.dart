import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/screens/category/category_screen.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:e_commerce/screens/home/home_screen.dart';
import 'package:e_commerce/screens/user/post_login_user_screen.dart';
import 'package:e_commerce/screens/user/pre_login_user_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class MainLayoutScreen extends StatefulWidget {
  final int selectedIndex;
  const MainLayoutScreen({super.key, this.selectedIndex = 0});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;
  bool isLoggedIn = false;

  void getUserStatus() async{
    bool status = await UserService.userIsLoggedIn();
    print("Logged in status = $status");
    setState(()  {
      isLoggedIn = status;
    });
  }

  @override
  void initState() {
    _currentIndex = widget.selectedIndex;
    getUserStatus();
    Cart.getCartItems();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeScreen(), //Home Page
      const CategoryScreen(), //Category Page
      const CartScreen(), //Cart Page
      isLoggedIn ? PostLoginUserScreen() : PreLoginUserScreen()
    ];
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(child: screens[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 10,
        currentIndex: _currentIndex,
        showSelectedLabels: true,
        // showUnselectedLabels: true,
        selectedFontSize: 15,
        selectedItemColor: theme.colorScheme.primary,
        // unselectedLabelStyle: TextStyle(
        //     color: theme.unselectedWidgetColor,
        // ),
        unselectedIconTheme: IconThemeData(color: theme.unselectedWidgetColor),
        items: [
          BottomNavigationBarItem(
            backgroundColor: theme.scaffoldBackgroundColor,
            icon: Icon(Icons.home_outlined),
            label: 'home'.tr(),
          ),
          BottomNavigationBarItem(
            backgroundColor: theme.scaffoldBackgroundColor,
            icon: Icon(Icons.category_outlined),
            label: 'category'.tr(),
          ),
          BottomNavigationBarItem(
            backgroundColor: theme.scaffoldBackgroundColor,
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'cart'.tr(),
          ),
          BottomNavigationBarItem(
            backgroundColor: theme.scaffoldBackgroundColor,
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
