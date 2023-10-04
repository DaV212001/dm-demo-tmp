import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String title;
  final bool showMore;
  final Function()? smLink;
  final String? showMoreText;

  const Header(
      {super.key,
      required this.title,
      this.showMore = false,
      this.smLink,
      this.showMoreText});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 15, bottom: 10),
      padding: EdgeInsets.symmetric(
          horizontal: ScreenUtils.isTablet(context) ? 20 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: ScreenUtils.isTablet(context) ? 23 : 15),
          ),
          Visibility(
              visible: showMore,
              child: TextButton(
                onPressed: smLink,
                child: Text(
                  showMoreText ?? "",
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: ScreenUtils.isTablet(context) ? 20 : 12,
                      color: AppColors.primary),
                ),
              )),
        ],
      ),
    );
  }
}
