import 'package:e_commerce/components/svg_icon.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/screens/category/category_screen.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:e_commerce/screens/home/home_screen.dart';
import 'package:e_commerce/screens/user/post_login_user_screen.dart';
import 'package:e_commerce/screens/user/pre_login_user_screen.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:easy_localization/easy_localization.dart';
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
    bool status = await AuthService.isUserLoggedIn();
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
          icon: SvgIcon(
            image: Assets.iconsHome,
            color: activeColor,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsHome,
            color: inactiveColor,
          ),
          title: ('home'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/home')),
      PersistentBottomNavBarItem(
          icon: SvgIcon(
            image: Assets.iconsCategory,
            color: activeColor,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsCategory,
            color: inactiveColor,
          ),
          title: ('category'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/category')),
      PersistentBottomNavBarItem(
          icon: SvgIcon(
            image: Assets.iconsCart,
            color: activeColor,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsCart,
            color: inactiveColor,
          ),
          title: ('cart'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/cart')),
      PersistentBottomNavBarItem(
          icon: SvgIcon(
            image: Assets.iconsProfile,
            color: activeColor,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsProfile,
            color: inactiveColor,
          ),
          title: ('profile'.tr()),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/profile')),
    ];
  }
}
