import 'package:e_commerce/components/button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';

import '../../../utils/screen_utils.dart';
import '../../wallet/make_deposit.dart';

class AlertWallet extends StatelessWidget {
  AlertWallet({super.key});

  @override
  Widget build(BuildContext context) {
    TextStyle _style = TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: Theme.of(context).unselectedWidgetColor);
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Container(
      height: isTablet ? 400.h : 250.h,
      width: isTablet ? 275.w : 400.w,
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            'insufficient_balance'.tr(),
            style: _style,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    "decrease".tr(),
                    style:
                        TextStyle(color: theme.primaryColor, fontSize: 14.sp),
                  )),
              Button(
                  text: "deposit".tr(),
                  press: () async {
                    await PersistentNavBarNavigator.pushNewScreen(
                      context,
                      screen: MakeDeposit(),
                      withNavBar: false,
                      pageTransitionAnimation:
                          PageTransitionAnimation.cupertino,
                    );
                    Navigator.of(context).pop();
                  })
            ],
          )
        ],
      ),
    );
  }
}
