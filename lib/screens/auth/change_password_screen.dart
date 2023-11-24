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

  Future changePassword(String password, String new_password) async {
    var response;
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar success = SnackBar(
        content: Text(
      "password_change_successful".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed = SnackBar(
        content: Text(
      "password_change_failed".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed2 = SnackBar(
        content: Text(
      "password_change_error_url".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    try {
      UserService service = UserService();
      response = await service.change_Password(password, new_password);
      print("==========response1 ==== ${response.statusCode}");
      if (response.statusCode == 200) {
        // The change Password was successful.
        ScaffoldMessenger.of(context).showSnackBar(success);
        AuthService.logout();
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/main',
          (route) => false,
        );
      } else {
        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(failed);
      }
    } catch (e) {
      print(e);
      setState(() {
        awaitResponse = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(failed2);
    }
    return response;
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
                        SnackBar success = SnackBar(
                            content: Text(
                          "confirm_your_password_error".tr(),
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
                        if (confirmNewPasswordController.text.length == 0) {
                          ScaffoldMessenger.of(context).showSnackBar(success);
                        }
                        if (newPasswordController.text !=
                            confirmNewPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(failed);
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
