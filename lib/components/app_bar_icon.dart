import 'package:e_commerce/components/svg_icon.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBarIcon extends StatelessWidget {
  final SvgIcon icon;
  final int number;
  final Function() onPress;
  final bool showNum;

  const AppBarIcon(
      {super.key,
      required this.icon,
      required this.number,
      required this.onPress,
      this.showNum = true});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    return Stack(
      children: [
        Padding(
            padding: EdgeInsets.symmetric(vertical: isTablet ? 0 : 3.h),
            child: IconButton(onPressed: onPress, icon: icon)),
        Visibility(
          visible: number != 0,
          child: Positioned(
            top: isTablet ? 5 : 10,
            right: isTablet ? 5 : 8,
            child: Container(
              padding: EdgeInsets.all(isTablet ? 8 : 5.r),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.buttonTheme.colorScheme?.primary),
              child: Visibility(
                visible: showNum,
                replacement: SizedBox(
                  height: isTablet ? 0.5.h : 5.h,
                  width: isTablet ? 0.5.w : 5.h,
                ),
                child: Text(
                  number.toString(),
                  style: TextStyle(
                      color: theme.buttonTheme.colorScheme?.secondary,
                      fontWeight: FontWeight.bold,
                      fontSize: 13.sp),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
