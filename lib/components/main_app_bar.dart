import 'package:e_commerce/components/app_bar_cart_icon.dart';
import 'package:e_commerce/components/app_bar_search_bar.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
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
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: const IconThemeData(
        color: Colors.black, // Change the color to your desired color
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      title:buildTitle(),
      leading: buildLeading(context),
      actions: buildActionsList(),
      automaticallyImplyLeading: !hasSearchAndActions,
    );
  }
 Widget? buildLeading(BuildContext context){
    if(!hasSearchAndActions && title != ""){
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
    if (hasSearchAndActions && specialAction == null) {
      return GestureDetector(
        onTap: () {
          // Later go to search page
          print("Tap detected+++++++++++++");
        },
        child: const AppBarSearchBar(),
      );
    } else {
      return Text(
        title,
        style: const TextStyle(
            color: AppColors.primary,
            fontSize: 20,
            fontWeight: FontWeight.bold),
      );
    }
  }

  List<Widget>? buildActionsList() {
    if (hasSearchAndActions && specialAction == null) {
      return [const AppBarCartIcon()];
    } else if(specialAction != null){
      return specialAction;
    }
    return null;
  }
}
