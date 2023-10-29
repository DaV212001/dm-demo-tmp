import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    final bool isTablet = ScreenUtils.isTablet(context);
    ThemeData theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.only(top: isTablet ? 5.h : 10.h, bottom: 3.h),
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 20.h : 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                letterSpacing: 0.75,
                fontSize: isTablet ? 15.sp : 17.sp,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.tertiary),
          ),
          Visibility(
              visible: showMore,
              child: TextButton(
                onPressed: smLink,
                child: Text(showMoreText ?? "",
                    style: TextStyle(
                        fontSize: isTablet ? 14.sp : 16.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.colorScheme.primary)),
              )),
        ],
      ),
    );
  }
}
