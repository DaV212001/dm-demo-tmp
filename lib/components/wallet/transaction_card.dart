import 'package:e_commerce/models/wallet_transaction.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionCard extends StatelessWidget {
  final WalletTransaction transaction;

  const TransactionCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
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
          SizedBox(

            width: 10.w,
          ),
          Text(
            transaction.bankName.toString(),
            style: TextStyle(
                fontSize: isTablet ? 12.sp : 18.sp,
                fontWeight: FontWeight.w400),
          ),
          SizedBox(
            width: 10.w,
          ),
          Text(
            transaction.amount.toString(),
            style: TextStyle(
                fontSize: isTablet ? 12.sp : 18.sp,
                fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
