import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String title;
  final bool showMore;
  final String smLink;
  const Header({super.key, required this.title, this.showMore = false, this.smLink = ""});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 15, bottom: 10),
      padding: EdgeInsets.symmetric(horizontal: ScreenUtils.isTablet(context) ? 20 : 10),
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
            child: GestureDetector(
              onTap: () {
                //Later : add a router link
              },
              child: Text(
                "show_more".tr(),
                style: TextStyle(
                    fontWeight: FontWeight.w300,
                    fontSize: ScreenUtils.isTablet(context) ? 20 : 12,
                    color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
