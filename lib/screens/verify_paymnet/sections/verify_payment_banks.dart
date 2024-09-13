import 'package:e_commerce/components/verify_payment/bank_card.dart';
import 'package:e_commerce/models/order_info.dart';
import 'package:e_commerce/models/payment.dart';
import 'package:e_commerce/screens/verify_paymnet/verify_payment_form_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';

class VerifyPaymentBanks extends StatelessWidget {
  final int popTimes;
  final String reference;
  final OrderInfo orderInfo;
  final List<Payment> banks;

  const VerifyPaymentBanks(
      {super.key,
      required this.banks,
      required this.reference,
      required this.orderInfo,
      required this.popTimes});

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    final double desiredItemWidth = isTablet ? 115.w : 200.w;
    final double desiredItemHeight = isTablet ? 120.h : 110.h;
    final double childAspectRatio = desiredItemWidth / desiredItemHeight;
    return GridView.builder(
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: childAspectRatio,
            // increasing will make it thinner while decreasing will make it wider
            crossAxisCount: 1,
            mainAxisSpacing: isTablet ? 10.h : 5.h,
            crossAxisSpacing: isTablet ? 10.w : 5.w),
        itemCount: banks.length,
        itemBuilder: (context, index) {
          return BankCard(
            bank: banks[index],
            onTap: () {
              PersistentNavBarNavigator.pushNewScreen(
                context,
                screen: VerifyPaymentFormScreen(
                  bank: banks[index],
                  orderInfo: orderInfo,
                  reference: reference,
                  popTimes: popTimes,
                ),
                withNavBar: false,
                pageTransitionAnimation: PageTransitionAnimation.cupertino,
              );
            },
          );
        });
  }
}
