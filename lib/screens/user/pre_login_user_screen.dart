import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:e_commerce/utils/update_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class PreLoginUserScreen extends StatefulWidget {
  const PreLoginUserScreen({super.key});

  @override
  State<PreLoginUserScreen> createState() => _PreLoginUserScreenState();
}

class _PreLoginUserScreenState extends State<PreLoginUserScreen> {
  @override
  void initState() {
    UpdateManager um = UpdateManager();
    um.showUpdateDialog(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.perm_identity_outlined,
            size: 100.sp,
          ),
          SizedBox(height: 10.h),
          Text(
            "why_login".tr(),
            style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 15.h),
          Container(
              padding: EdgeInsets.only(
                  left: isTablet ? 100.w : 50.w,
                  right: isTablet ? 100.w : 50.w,
                  bottom: 10.h),
              height: 50.h,
              width: double.infinity,
              child: Button(
                press: () {
                  pushNewScreen(
                    context,
                    screen: const LoginScreen(),
                    withNavBar: false,
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
                text: 'login'.tr(),
              ))
        ],
      ),
    ));
  }
}
