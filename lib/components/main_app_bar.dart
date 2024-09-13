import 'dart:async';

import 'package:e_commerce/components/app_bar_icon.dart';
import 'package:e_commerce/components/app_bar_search_bar.dart';
import 'package:e_commerce/components/svg_icon.dart';
import 'package:e_commerce/generated/assets.dart';
import 'package:e_commerce/screens/checkout/cart_screen.dart';
import 'package:e_commerce/screens/notification/notification_screen.dart';
import 'package:e_commerce/screens/search/search_screen.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/services/notification_service.dart';
import 'package:e_commerce/utils/cart.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';

class MainAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final bool hasBackButton;
  final bool hasSearchField;
  final bool hasMainIcons;
  final bool hasCartIcon;
  final List<Widget>? specialAction;
  final ValueChanged<String>? onSearchQueryChange;
  final FocusNode? focusNode;
  final Color? color;
  final Function()? specialBackButton;

  const MainAppBar(
      {Key? key,
      this.title = "",
      this.specialAction,
      this.hasMainIcons = true,
      this.hasBackButton = true,
      this.hasSearchField = true,
      this.hasCartIcon = true,
      this.onSearchQueryChange,
      this.focusNode,
      this.color,
      this.specialBackButton})
      : super(key: key);

  @override
  State<MainAppBar> createState() => _MainAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _MainAppBarState extends State<MainAppBar> {
  var cartNum = 0;
  var notificationNum = -1;
  late Timer timer;
  bool userIsLoggedIn = false;

  void getCartItemCounts() async {
    userIsLoggedIn = await AuthService.isUserLoggedIn();
    //Later find a better way
    timer = Timer.periodic(const Duration(milliseconds: 100), (timer) async {
      if (!mounted) {
        timer.cancel();
        // Stop the timer if the widget is not mounted
        return;
      }
      NotificationService service = NotificationService();
      int newNotificationNum = await service.getNumberOfUnreadNotification();
      if (cartNum == Cart.cartItemCount &&
          notificationNum == newNotificationNum) {
        return;
      }
      setState(() {
        cartNum = Cart.cartItemCount;
        notificationNum = newNotificationNum;
      });
    });
  }

  @override
  void initState() {
    super.initState();
    getCartItemCounts();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return AppBar(
      iconTheme: const IconThemeData(
        color: Colors.black,
      ),
      backgroundColor: widget.color ?? theme.scaffoldBackgroundColor,
      elevation: 0,
      title: buildTitle(theme),
      leading: buildLeading(context, theme),
      actions: buildActionsList(context),
      automaticallyImplyLeading: widget.specialAction == null,
    );
  }

  Widget? buildLeading(BuildContext context, ThemeData theme) {
    final bool isTablet = ScreenUtils.isTablet(context);
    if (isTablet && widget.hasBackButton) {
      return IconButton(
        icon: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: SvgIcon(
            image: Assets.iconsArrow,
            color: theme.colorScheme.primary,
            size: 30.sp,
          ),
        ),
        onPressed: () {
          if (widget.specialBackButton == null) {
            Navigator.of(context).pop();
          } else {
            widget.specialBackButton!();
          }
        },
        color: theme.primaryColor,
      );
    }
    if (widget.hasBackButton) {
      return BackButton(
        style: ButtonStyle(iconSize: MaterialStateProperty.resolveWith<double?>(
            (Set<MaterialState> states) {
          return isTablet ? 40.sp : 25.sp;
        })),
        onPressed: () {
          if (widget.specialBackButton == null) {
            Navigator.of(context).pop();
          } else {
            widget.specialBackButton!();
          }
        },
        color: theme.primaryColor,
      );
    }
    return null;
  }

  Widget? buildTitle(ThemeData theme) {
    final bool isTablet = ScreenUtils.isTablet(context);
    if (widget.title != "") {
      return Text(widget.title,
          style: TextStyle(
              fontSize: isTablet ? 13.sp : 20.sp,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor));
    } else if (widget.hasSearchField && widget.onSearchQueryChange == null) {
      //every page with a search bar
      return GestureDetector(
        child: const AppBarSearchBar(
          enabled: false,
        ),
        onTap: () {
          PersistentNavBarNavigator.pushNewScreen(
            context,
            screen: SearchScreen(),
            withNavBar: false,
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        },
      );
    } else if (widget.onSearchQueryChange != null) {
      return AppBarSearchBar(
        enabled: true,
        onSearchQueryChange: widget.onSearchQueryChange,
        focusNode: widget.focusNode,
      );
    }
    return null;
  }

  List<Widget>? buildActionsList(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    if (widget.specialAction == null && widget.hasMainIcons) {
      return [
        Visibility(
          visible: userIsLoggedIn,
          child: AppBarIcon(
            icon: SvgIcon(
              image: Assets.iconsNotification,
              color: theme.colorScheme.tertiary,
              size: isTablet ? 40.sp : 35.sp,
            ),
            number: notificationNum,
            showNum: false,
            onPress: () {
              PersistentNavBarNavigator.pushNewScreen(
                context,
                screen: NotificationScreen(),
                withNavBar: false,
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            },
          ),
        ),
        Visibility(
          visible: widget.hasCartIcon,
          child: AppBarIcon(
            icon: SvgIcon(
              image: Assets.iconsCart,
              color: theme.colorScheme.tertiary,
              size: isTablet ? 40.sp : 35.sp,
            ),
            number: cartNum,
            onPress: () {
              PersistentNavBarNavigator.pushNewScreen(
                context,
                screen: CartScreen(),
                withNavBar: false,
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            },
          ),
        ),
        SizedBox(width: 10.w),
      ];
    } else {
      return widget.specialAction;
    }
  }
}
