import 'dart:async';

import 'package:e_commerce/components/app_bar_icon.dart';
import 'package:e_commerce/components/app_bar_search_bar.dart';
import 'package:e_commerce/models/cart.dart';
import 'package:e_commerce/screens/search/search_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class MainAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final bool hasBackButton;
  final bool hasSearchField;
  final bool hasMainIcons;
  final List<Widget>? specialAction;
  final ValueChanged<String>? onSearchQueryChange;
  final FocusNode? focusNode;
  final Function()? specialBackButton;

  const MainAppBar(
      {Key? key,
      this.title = "",
      this.specialAction,
      this.hasMainIcons = true,
      this.hasBackButton = true,
      this.hasSearchField = true,
      this.onSearchQueryChange,
      this.focusNode,
      this.specialBackButton
      })
      : super(key: key);

  @override
  State<MainAppBar> createState() => _MainAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _MainAppBarState extends State<MainAppBar> {
  var num = 0;
  late Timer timer;

  void getCartItemCounts() async {
    //Later find a better way
    timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (!mounted) {
        timer.cancel();
        // Stop the timer if the widget is not mounted
        return;
      }
      Cart.updateItemCount();
      if(num == Cart.num){
        return;
      }
      setState(() {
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
        color: Colors.black,
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: buildTitle(),
      leading: buildLeading(context),
      actions: buildActionsList(),
      automaticallyImplyLeading: widget.specialAction == null,
    );
  }

  Widget? buildLeading(BuildContext context) {
    if (widget.hasBackButton) {
      return BackButton(
        onPressed: () {
          if(widget.specialBackButton == null){
            Navigator.of(context).pop();
          } else {
            widget.specialBackButton!();
          }
        },
        color: AppColors.primary,
      );
    }
    return null;
  }

  Widget? buildTitle() {
    if (widget.title != "") {
      return Text(
        widget.title,
        style: const TextStyle(
            color: AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.bold),
      );
    } else if (widget.hasSearchField && widget.onSearchQueryChange == null) {
      //every page with a search bar
      return GestureDetector(
        child: const AppBarSearchBar(
          enabled: false,
        ),
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const SearchScreen()));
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

  List<Widget>? buildActionsList() {
    if (widget.specialAction == null && widget.hasMainIcons) {
      return [
        const AppBarIcon(
          //Later use actual numbers
          icon: Icon(
            Icons.notifications_none_outlined,
            color: Colors.black,
            size: 35,
          ),
          number: 0,
        ),
        AppBarIcon(
          icon: const Icon(
            Icons.shopping_cart_outlined,
            color: Colors.black,
            size: 35,
          ),
          number: num,
        ),
        const SizedBox(width: 10),
      ];
    } else {
      return widget.specialAction;
    }
  }
}
