import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/payment.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BankCard extends StatelessWidget {
  final Payment bank;
  final Function() onTap;

  const BankCard({super.key, required this.bank, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Ink(
      child: InkWell(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(
              horizontal: isTablet ? 0.w : 10.w, vertical: 10.h),
          padding: EdgeInsets.only(
              top: isTablet ? 5.w : 10.h,
              right: isTablet ? 5.w : 10.w,
              left: isTablet ? 5.w : 10.w),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.all(Radius.circular(10.r)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                  width: double.infinity,
                  height: isTablet ? 105.h : 110.h,
                  child: ClipRRect(
                    borderRadius: AppTheme.topBorderRadius,
                    child: CachedImage(
                      url: bank.image,
                      fit: BoxFit.contain,
                    ),
                  )),
              Text(
                bank.name,
                style: TextStyle(
                    fontSize: isTablet ? 12.sp : 18.sp,
                    fontWeight: FontWeight.w600),
              ),
              Text(
                bank.accountHolderName ?? "",
                style: TextStyle(
                    color: theme.colorScheme.secondaryContainer,
                    fontSize: isTablet ? 9.sp : 13.sp),
              ),
              Text(
                bank.accountNo ?? "",
                style: TextStyle(
                    color: theme.colorScheme.secondaryContainer,
                    fontSize: isTablet ? 9.sp : 13.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
