import 'dart:async';

import 'package:e_commerce/components/app_bar_cart_icon.dart';
import 'package:e_commerce/components/app_bar_search_bar.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class MainAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final bool hasSearchAndActions;
  final List<Widget>? specialAction;

  const MainAppBar({
    Key? key,
    this.title = "",
    this.hasSearchAndActions = false,
    this.specialAction,
  }) : super(key: key);

  @override
  State<MainAppBar> createState() => _MainAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _MainAppBarState extends State<MainAppBar> {
  var num = 0;
  late Timer timer;

  void getCartItemCounts() {//Later find a better way
    timer = Timer.periodic(const Duration(milliseconds: 1), (timer) {
      if (!mounted) {
        timer.cancel(); // Stop the timer if the widget is not mounted
        return;
      }
      setState(() {
        Cart.updateItemCount();
        num = Cart.num;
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
    return AppBar(
      iconTheme: const IconThemeData(
        color: Colors.black, // Change the color to your desired color
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: buildTitle(),
      leading: buildLeading(context),
      actions: buildActionsList(),
      automaticallyImplyLeading: !widget.hasSearchAndActions,
    );
  }

  Widget? buildLeading(BuildContext context) {
    if (!widget.hasSearchAndActions && widget.title != "") {
      return BackButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        color: AppColors.primary,
      );
    }
    return null;
  }

  Widget buildTitle() {
    if (widget.hasSearchAndActions && widget.specialAction == null) {
      return GestureDetector(
        onTap: () {
          // Later go to search page
          print("Tap detected+++++++++++++");
        },
        child: const AppBarSearchBar(),
      );
    } else {
      return Text(
        widget.title,
        style: const TextStyle(
            color: AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.bold),
      );
    }
  }

  List<Widget>? buildActionsList() {
    if (widget.hasSearchAndActions && widget.specialAction == null) {
      return [
        const AppBarIcon(
          //Later use actual numbers
          icon: Icon(
            Icons.notifications_none_outlined,
            color: Colors.black,
            size: 38,
          ),
          number: 0,
        ),
        AppBarIcon(
          icon: const Icon(
            Icons.shopping_cart_outlined,
            color: Colors.black,
            size: 40,
          ),
          number: num,
        )
      ];
    } else if (widget.specialAction != null) {
      return widget.specialAction;
    }
    return null;
  }
}
