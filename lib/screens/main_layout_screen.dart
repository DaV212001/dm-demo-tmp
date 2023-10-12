import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/screens/category/category_screen.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:e_commerce/screens/home/home_screen.dart';
import 'package:e_commerce/screens/user/post_login_user_screen.dart';
import 'package:e_commerce/screens/user/pre_login_user_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  late PersistentTabController _controller;
  bool isLoggedIn = false;

  void getUserStatus() async {
    bool status = await UserService.userIsLoggedIn();
    print("Logged in status = $status");
    setState(() {
      isLoggedIn = status;
    });
  }

  @override
  void initState() {
    _controller = PersistentTabController();
    getUserStatus();
    Cart.getCartItems();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> _buildScreens() {
      return [
        const HomeScreen(), //Home Page
        const CategoryScreen(), //Category Page
        const CartScreen(), //Cart Page
        isLoggedIn ? PostLoginUserScreen() : PreLoginUserScreen()
      ];
    }

    final ThemeData theme = Theme.of(context);
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      confineInSafeArea: true,
      backgroundColor: theme.bottomNavigationBarTheme.backgroundColor!,
      popAllScreensOnTapOfSelectedTab: true,
      popActionScreens: PopActionScreensType.all,
      itemAnimationProperties: ItemAnimationProperties(
        duration: Duration(milliseconds: 200),
        curve: Curves.ease,
      ),
      screenTransitionAnimation: ScreenTransitionAnimation(
        animateTabTransition: true,
        curve: Curves.ease,
        duration: Duration(milliseconds: 200),
      ),
      navBarStyle: NavBarStyle.style6,
    );
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    Color activeColor = Theme.of(context).colorScheme.primary;
    Color inactiveColor = Theme.of(context).unselectedWidgetColor;
    return [
      PersistentBottomNavBarItem(
          icon: Icon(CupertinoIcons.home),
          title: ('home'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/home')),
      PersistentBottomNavBarItem(
          icon: Icon(Icons.category_outlined),
          title: ('category'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/category')),
      PersistentBottomNavBarItem(
          icon: Icon(CupertinoIcons.cart),
          title: ('cart'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/cart')),
      PersistentBottomNavBarItem(
          icon: Icon(CupertinoIcons.profile_circled),
          title: ('profile'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/profile')),
    ];
  }
}
