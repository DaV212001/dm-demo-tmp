import 'package:e_commerce/components/cached_image.dart';
import 'package:e_commerce/models/wallet_transaction.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:moment_dart/moment_dart.dart';

class TransactionCard extends StatelessWidget {
  final WalletTransaction transaction;

  const TransactionCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    Moment m = Moment.parse(transaction.createdAt.toString());
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: isTablet ? 0.w : 10.w),
      padding: EdgeInsets.only(
          top: isTablet ? 5.w : 10.h,
          right: isTablet ? 5.w : 10.w,
          left: isTablet ? 5.w : 10.w),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.all(Radius.circular(10.r)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(width: 10.w),
          Container(
              width: isTablet ? 75.w : 75.w,
              height: isTablet ? 65.h : 50.h,
              child: ClipRRect(
                borderRadius: AppTheme.topBorderRadius,
                child: CachedImage(
                    url: transaction.bankImage, fit: BoxFit.fitWidth),
              )),
          SizedBox(width: 10.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Added",
                style: TextStyle(
                    fontSize: isTablet ? 12.sp : 18.sp,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 5.h,
              ),
              Text(
                '${m.format('MMMM')} ${transaction.createdAt.day}-${transaction.createdAt.year}'
                ' ${m.format('HH:mm')}',
                style: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w200),
              )
            ],
          ),
          SizedBox(
            width: 15.w,
          ),
          Text(
            "etb".tr(args: [transaction.amount.toString()]),
            style: TextStyle(
                fontSize: isTablet ? 12.sp : 16.sp,
                color: theme.colorScheme.primary),
          ),
        ],
      ),
    );
  }
}
