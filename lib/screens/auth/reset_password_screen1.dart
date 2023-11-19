import 'dart:convert';

import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

import '../../services/user_service.dart';

class ResetPasswordScreen1 extends StatefulWidget {
  String phone;
  String otp;
  ResetPasswordScreen1({super.key, required this.phone, required this.otp});

  @override
  State<ResetPasswordScreen1> createState() => _ResetPasswordScreen1State();
}

class _ResetPasswordScreen1State extends State<ResetPasswordScreen1> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  Future<http.Response?> resetPassword(String password) async {
    print(widget.otp);
    final bool isTablet = ScreenUtils.isTablet(context);

    try {
      UserService service = UserService();
      var response = await service.resetPassword(
          widget.phone!, widget.otp, password
      );
      final jsonData = json.decode(response.body);
      print("jsonData ${jsonData['message']}");
      print(jsonData);
      print(jsonData["message"]);
      return response;
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      print(e);
    }
  }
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
                            setState(() {
                              _isLoading = true;
                            });

                            var response = await resetPassword(passwordController.text);
                            final jsonData = json.decode(response!.body);
                            print("jsonData ${jsonData['message']}");
                            print(jsonData);
                            print(jsonData["message"]);
                            print("response?.statusCode ${response?.statusCode}");
                            print("jsonData = $jsonData");
                            if(response?.statusCode == 200){
                              setState(() {
                                _isLoading = false;
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  closeIconColor: Colors.white,
                                  showCloseIcon: true,
                                  duration: Duration(
                                      seconds: 3
                                  ),
                                  content: Text('password_reset_success'.tr(),
                                      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle),
                                ),
                              );
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //       builder: (context) =>
                              //           ResetPasswordScreen1(
                              //             phone: phoneNumberController.text,
                              //             otp: codeController.text,
                              //           )),
                              // );
                              Navigator.of(context).pop();
                            }else{
                              setState(() {
                                _isLoading = false;
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  closeIconColor: Colors.white,
                                  showCloseIcon: true,
                                  duration: Duration(
                                      seconds: 3
                                  ),
                                  content: Text('password_reset_failed'.tr(),
                                      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle),
                                ),
                              );
                              Navigator.of(context).pop();
                            }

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
