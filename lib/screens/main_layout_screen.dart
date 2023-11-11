import 'package:e_commerce/components/svg_icon.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/screens/category/category_screen.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:e_commerce/screens/home/home_screen.dart';
import 'package:e_commerce/screens/user/post_login_user_screen.dart';
import 'package:e_commerce/screens/user/pre_login_user_screen.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';
import 'package:url_launcher/url_launcher.dart';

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

      floatingActionButton: OutlinedButton.icon(
          onPressed: ()async{
            // const url = "tel:1234"; //TODO  replace with the actual number
            // if (await canLaunchUrl(Uri.parse(url))) {
            // await launchUrl(Uri.parse(url));
            // } else {
            // throw 'Could not launch $url';
            // }
          },
          icon: Icon(Icons.phone),
          label: Text("Call")),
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
      navBarHeight: 60.h,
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
            size: 30.sp,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsHome,
            color: inactiveColor,
            size: 30.sp,
          ),
          title: ('home'.tr()),
          textStyle: TextStyle(
              fontSize: 10.sp
          ),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/home')),
      PersistentBottomNavBarItem(
          icon: SvgIcon(
            image: Assets.iconsCategory,
            color: activeColor,
            size: 30.sp,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsCategory,
            color: inactiveColor,
            size: 30.sp,
          ),
          title: ('category'.tr()),
          textStyle: TextStyle(
            fontSize: 10.sp
          ),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/category')),
      PersistentBottomNavBarItem(
          icon: SvgIcon(
            image: Assets.iconsCart,
            color: activeColor,
            size: 30.sp,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsCart,
            color: inactiveColor,
            size: 30.sp,
          ),
          title: ('cart'.tr()),
          textStyle: TextStyle(
              fontSize: 10.sp
          ),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/cart')),
      PersistentBottomNavBarItem(
          icon: SvgIcon(
            image: Assets.iconsProfile,
            color: activeColor,
            size: 30.sp,
          ),
          inactiveIcon: SvgIcon(
            image: Assets.iconsProfile,
            color: inactiveColor,
            size: 30.sp,
          ),
          title: ('profile'.tr()),
          textStyle: TextStyle(
              fontSize: 10.sp
          ),
          activeColorPrimary: activeColor,
          inactiveColorPrimary: inactiveColor,
          routeAndNavigatorSettings:
              RouteAndNavigatorSettings(initialRoute: '/profile')),
    ];
  }
}
