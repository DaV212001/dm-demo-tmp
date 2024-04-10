import 'package:e_commerce/models/order_info.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerifyPaymentHeader extends StatelessWidget {
  final OrderInfo orderInfo;

  const VerifyPaymentHeader({super.key, required this.orderInfo});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    ThemeData theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.only(top: isTablet ? 5.h : 10.h, bottom: 3.h),
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 30.w : 20.w),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    "amount".tr(),
                    style: TextStyle(
                        letterSpacing: 0.75,
                        fontSize: isTablet ? 15.sp : 17.sp,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.tertiary),
                  ),
                  Text(orderInfo.amount,
                      style: TextStyle(
                          fontSize: isTablet ? 12.sp : 14.sp,
                          fontWeight: FontWeight.w500,
                          color: theme.colorScheme.primary)),
                ],
              ),
              Column(
                children: [
                  Text(
                    "status".tr(),
                    style: TextStyle(
                        letterSpacing: 0.75,
                        fontSize: isTablet ? 15.sp : 17.sp,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.tertiary),
                  ),
                  Text(orderInfo.status,
                      style: TextStyle(
                          fontSize: isTablet ? 12.sp : 14.sp,
                          fontWeight: FontWeight.w500,
                          color: theme.colorScheme.primary)),
                ],
              ),
            ],
          ),
          Divider()
        ],
      ),
    );
  }
}
