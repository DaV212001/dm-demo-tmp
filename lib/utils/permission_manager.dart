import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PermissionManager {
  Future<void> alertLocationUse(BuildContext context, Function() goForward ) async {
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    final prefs = await SharedPreferences.getInstance();
    final hasLaunchedBefore =
        prefs.getBool('hasLaunchedDigitalMerkatoLocationBefore') ?? false;
    if (hasLaunchedBefore) {
      goForward();
    } else {
      await showDialog(
        context: context,
        builder: (context) {
          return WillPopScope(
            onWillPop: () async {
              if (true) {}
              return true;
            },
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              backgroundColor: Theme
                  .of(context)
                  .cardColor,
              child: Container(
                height: isTablet ? 550.h : 400.h,
                width: isTablet ? 275.w : 400.w,
                padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
                margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "location_permission_title".tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.sp,
                        color: theme.canvasColor,
                      ),
                    ),
                    Text(
                      "location_permission_body".tr(),
                      style: TextStyle(
                        color: theme.colorScheme.tertiary,
                        fontWeight: FontWeight.normal,
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Button(
                            text: "agree".tr(),
                            press: () async {
                              await prefs.setBool('hasLaunchedDigitalMerkatoLocationBefore', true);
                              Navigator.of(context).pop();
                              goForward();
                            }),
                        SizedBox(height: 10.h),
                        TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              "go_back".tr(),
                              style: TextStyle(
                                  color: theme.canvasColor,
                                  fontSize: 14.sp),
                            )),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        },
      );
    }
  }
}