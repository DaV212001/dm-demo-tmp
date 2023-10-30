import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetPasswordScreen1 extends StatefulWidget {
  const ResetPasswordScreen1({super.key});

  @override
  State<ResetPasswordScreen1> createState() => _ResetPasswordScreen1State();
}

class _ResetPasswordScreen1State extends State<ResetPasswordScreen1> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: MainAppBar(title: "reset_password".tr(), hasMainIcons: false),
        body: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Container(
                padding: EdgeInsets.only(
                  left: isTablet ? 80.w : 40.w,
                  right: isTablet ? 80.w : 40.w,
                  top: isTablet ? 50.h : 10.h,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 20.h),
                      PasswordFormField(
                          controller: passwordController,
                          label: "password".tr()),
                      SizedBox(height: 20.h),
                      PasswordFormField(
                          controller: confirmPasswordController,
                          label: "confirm_password".tr()),
                      SizedBox(height: 20.h),
                      Button(
                        press: () {
                          SnackBar success = SnackBar(
                              content: Text(
                            'Password reset successful', // Todo Localization
                            style: isTablet
                                ? AppTheme.snackBarStyleTablet
                                : AppTheme.snackBarStyle,
                          ));
                          SnackBar failed = SnackBar(
                              content: Text(
                            "confirm_your_password_error".tr(),
                            style: isTablet
                                ? AppTheme.snackBarStyleTablet
                                : AppTheme.snackBarStyle,
                          ));
                          SnackBar failed2 = SnackBar(
                              content: Text(
                            "confirmation_is_different_error".tr(),
                            style: isTablet
                                ? AppTheme.snackBarStyleTablet
                                : AppTheme.snackBarStyle,
                          ));
                          if (confirmPasswordController.text.length == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(failed);
                          }
                          if (passwordController.text !=
                              confirmPasswordController.text) {
                            ScaffoldMessenger.of(context).showSnackBar(failed2);
                          }
                          if (formKey.currentState!.validate() &&
                              passwordController.text ==
                                  confirmPasswordController.text) {
                            ScaffoldMessenger.of(context).showSnackBar(success);
                            //Todo Logging in code
                          }
                        },
                        text: 'reset'.tr(),
                      )
                    ],
                  ),
                ))
          ],
        ));
  }
}
