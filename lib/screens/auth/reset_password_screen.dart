import 'dart:convert';

import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../services/user_service.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String phone;
  final String otp;

  ResetPasswordScreen({super.key, required this.phone, required this.otp});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool _isLoading = false;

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
                        awaitResponse: _isLoading,
                        press: () async {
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
                            setState(() {
                              _isLoading = true;
                            });
                            resetPassword();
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

  Future<void> resetPassword() async {
    final bool isTablet = ScreenUtils.isTablet(context);
    try {
      print(widget.phone + " " + widget.otp + " " + passwordController.text);
      final response = await UserService.resetPassword(
          "0" + widget.phone, widget.otp, passwordController.text);
      final jsonData = json.decode(response.body);
      // print("jsonData ${jsonData['message']}");

      if (response.statusCode == 200) {
        _handlePasswordResetSuccess(isTablet);
      } else {
        _handlePasswordResetFailure(isTablet, jsonData['message']);
      }
    } catch (e) {
      print(e);
      _handleFailure(e.toString());
    }
  }

  void _handlePasswordResetSuccess(bool isTablet) {
    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        closeIconColor: Colors.white,
        showCloseIcon: true,
        duration: Duration(seconds: 3),
        content: Text(
          'password_reset_successful'.tr(),
          style:
              isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
        ),
      ),
    );

    Navigator.of(context).pop();
  }

  void _handlePasswordResetFailure(bool isTablet, String? message) {
    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        closeIconColor: Colors.white,
        showCloseIcon: true,
        duration: Duration(seconds: 3),
        content: Text(
          message ?? 'password_reset_failed'.tr(),
          style:
              isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
        ),
      ),
    );
  }

  void _handleFailure(String message) {
    setState(() {
      _isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(_buildSnackBar(message));
  }

  SnackBar _buildSnackBar(String message) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return SnackBar(
      closeIconColor: Colors.white,
      showCloseIcon: true,
      duration: Duration(seconds: 3),
      content: Text(
        message,
        style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
      ),
    );
  }
}
