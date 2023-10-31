import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomCostBar extends StatelessWidget {
  final ValueChanged<Null>? refresh;
  final String buttonLabel;
  final double price;
  final String deliveryText;
  final Function() onClick;
  final bool showErrorText;
  final double? discountPrice;
  final String? errorText;

  const BottomCostBar(
      {super.key,
      this.refresh,
      required this.buttonLabel,
      required this.price,
      required this.deliveryText,
      required this.onClick,
      this.discountPrice,
      this.showErrorText = false,
      this.errorText});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return BottomAppBar(
      child: Container(
        decoration: BoxDecoration(
          color: theme.buttonTheme.colorScheme?.primaryContainer,
        ),
        height: 80.h,
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
            child: buildBottomAppBarContent(context)),
      ),
    );
  }

  Widget buildBottomAppBarContent(BuildContext context) {
    if (showErrorText && errorText != null) {
      return Center(
        child: Text(
          errorText!,
          textAlign: TextAlign.center,
        ),
      );
    }
    bool discounted = discountPrice != null ? discountPrice! < price : false;
    // discounted = false;

    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (discounted)
            FittedBox(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Price: ',
                    style: TextStyle(
                        fontSize: isTablet ? 15.sp : 18.sp,
                        color: theme.colorScheme.tertiary,
                        fontWeight: FontWeight.w500),
                  ),
                    Text(
                  "etb".tr(args: [discountPrice.toString()]),
                      style: TextStyle(
                          color: theme.colorScheme.tertiary,
                          fontSize: isTablet ? 15.sp : 18.sp,
                          fontWeight: FontWeight.w500),
                    ),
                ],
              ),
            ),
            FittedBox(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Price: ',
                    style: TextStyle(
                        decoration:
                        discounted ? TextDecoration.lineThrough : null,
                        color: discounted
                            ? theme.colorScheme.secondaryContainer
                            : theme.colorScheme.tertiary,
                        fontSize: discounted
                            ? isTablet ? 15.sp : 15.sp
                            : isTablet ? 15.sp : 18.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "etb".tr(args: [price.toString()]),
                    style: TextStyle(
                        decoration:
                        discounted ? TextDecoration.lineThrough : null,
                        color: discounted
                            ? theme.colorScheme.secondaryContainer
                            : theme.colorScheme.tertiary,
                        fontSize:  discounted
                            ? isTablet ? 15.sp : 15.sp
                            : isTablet ? 15.sp : 16.sp,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            // Text(
            //   deliveryText,
            //   style: TextStyle(
            //       fontSize: isTablet ? 20 : 14,
            //       color: theme.colorScheme.secondaryContainer,
            //       fontWeight: FontWeight.w500),
            // ),
          ],
        ),
        SizedBox(
          width: isTablet? 150.w: 200.w,
          height: 50.h,
          child: Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.buttonTheme.colorScheme?.primary,
                // fixedSize: Size(isTablet ? 200 : 130,
                //     isTablet ? 50 : 35)
              ),
              onPressed: onClick,
              child: FittedBox(
                child: Text(
                  buttonLabel,
                  style: TextStyle(
                    color: theme.buttonTheme.colorScheme?.secondary,
                    fontSize: isTablet ? 17.spMax : 20.spMax,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
