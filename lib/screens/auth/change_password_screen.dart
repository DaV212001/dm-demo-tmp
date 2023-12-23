import 'dart:convert';

import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final formerPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form
  bool awaitResponse = false;

  Future<void> changePassword(String password, String newPassword) async {
    try {
      final UserService service = UserService();
      final response = await service.changePassword(password, newPassword);
      print("==========response1 ==== ${response.statusCode}");

      if (response.statusCode == 200) {
        // The change Password was successful.
        ScaffoldMessenger.of(context).showSnackBar(
            _buildSnackBar("password_change_successful".tr()));
        AuthService.logout();
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/main',
          (route) => false,
        );
      } else {
        _handleFailedResponse(response);
      }
    } catch (e) {
      print(e);
      _handleException(e);
    }
  }

  SnackBar _buildSnackBar(String message) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return SnackBar(
      content: Text(
        message,
        style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
      ),
    );
  }

  void _handleFailedResponse(dynamic response) {
    final message = jsonDecode(response.body)["message"];
    ScaffoldMessenger.of(context)
        .showSnackBar(_buildSnackBar(message));
    setState(() {
      awaitResponse = false;
    });
  }

  void _handleException(dynamic e) {
    setState(() {
      awaitResponse = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(_buildSnackBar(e.toString()));
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "change_password".tr(),
          hasMainIcons: false,
        ),
        body: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Container(
              padding: EdgeInsets.only(
                left: isTablet ? 80.w : 40.w,
                right: isTablet ? 80.w : 40.w,
                top: 50.h,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    PasswordFormField(
                      controller: formerPasswordController,
                      label: "old_password".tr(),
                    ),
                    SizedBox(height: 20.h),
                    PasswordFormField(
                      controller: newPasswordController,
                      label: "new_password".tr(),
                    ),
                    SizedBox(height: 20.h),
                    PasswordFormField(
                      controller: confirmNewPasswordController,
                      label: "confirm_new_password".tr(),
                    ),
                    SizedBox(height: 20.h),
                    Button(
                      awaitResponse: awaitResponse,
                      press: () async {
                        final bool isTablet = ScreenUtils.isTablet(context);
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
                        if (confirmNewPasswordController.text.length == 0) {
                          ScaffoldMessenger.of(context).showSnackBar(failed);
                        }
                        if (newPasswordController.text !=
                            confirmNewPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(failed2);
                        }
                        if (formKey.currentState!.validate() &&
                            newPasswordController.text ==
                                confirmNewPasswordController.text) {
                          setState(() {
                            awaitResponse = true;
                          });
                          await changePassword(formerPasswordController.text,
                              newPasswordController.text);
                        }
                      },
                      text: 'submit'.tr(),
                    )
                  ],
                ),
              )),
        ));
  }
}
