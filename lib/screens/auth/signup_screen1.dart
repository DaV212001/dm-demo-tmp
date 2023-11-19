import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:e_commerce/components/auth/code_form_field.dart';
import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/verify_phone_screen.dart';
import 'package:e_commerce/screens/user/post_login_user_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

class SignupScreen1 extends StatefulWidget {
  final User user;

  SignupScreen1({super.key, required this.user});

  @override
  State<SignupScreen1> createState() => _SignupScreen1State();
}

class _SignupScreen1State extends State<SignupScreen1> {
  String stringResponse = '';
  Map mapResponse = {};
  Map dateResponse = {};
  bool correct = false;
  late Timer _timer;
  int _start = 60;
  bool resend = false;
  bool awaitResponse = false;

  void startTimer() {
    _start = 60;
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_start == 0) {
          setState(() {
            resend = true;
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  Future<http.Response?> _registration() async {
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar success = SnackBar(
        content: Text(
      "registration_successful".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed = SnackBar(
        content: Text(
      "registration_failed".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    try {
      widget.user.password = passwordController.text;
      UserService service = UserService();
      var response = await service.registerUser(widget.user);
      if (response.statusCode == 200) {
        await ScaffoldMessenger.of(context).showSnackBar(success);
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
      ScaffoldMessenger.of(context).showSnackBar(failed);
    }
    return null;
  }

  @override
  void initState() {
    startTimer();
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  final codeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: MainAppBar(title: "set_password".tr(), hasMainIcons: false),
        body: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Container(
                padding: EdgeInsets.only(
                    left: isTablet ? 80.w : 40.w,
                    right: isTablet ? 80.w : 40.w,
                    top: isTablet ? 50.h : 10.h),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Text(
                      //   "enter_otp_code".tr(),
                      //   style: TextStyle(
                      //     fontSize: isTablet ? 13.sp : 15.sp,
                      //   ),
                      // ),
                      // SizedBox(
                      //   height: 20.h,
                      // ),
                      // CodeFormField(controller: codeController),
                      // buildResendButtonOrCountdown(),
                      // SizedBox(
                      //   height: 20.h,
                      // ),
                      buildPasswordInput()
                    ],
                  ),
                ))
          ],
        ));
  }

  // Widget buildResendButtonOrCountdown() {
  //   Button submitButton = Button(
  //     awaitResponse: false,
  //     press: () async {
  //       print("buildResendButtonOrCountdown");
  //       if (formKey.currentState!.validate()) {
  //
  //         var response = await verifyPhone(widget.user.phone!, codeController.text);
  //         if(response?.statusCode == 200){
  //           setState(() {
  //             awaitResponse = false;
  //             correct = true;
  //           });
  //         }
  //         setState(() {
  //           awaitResponse = true;
  //         });
  //
  //
  //
  //         // Logging in code
  //       }
  //     },
  //     text: 'submit'.tr(),
  //   );
  //   if (!correct && resend) {
  //     return Column(
  //       children: [
  //         SizedBox(height: 20.h),
  //         Button(
  //           awaitResponse: false,
  //           press: () async {
  //             // if(response?.statusCode == 200){
  //             //   setState(() {
  //             //     correct = true;
  //             //   });
  //             //
  //             // }else{
  //             //   setState(() {
  //             //     correct = false;
  //             //   });
  //             //
  //             // }
  //
  //             print("resend".tr());
  //             // Resend in code
  //           },
  //           text: 'resend'.tr(),
  //         ),
  //         SizedBox(height: 20.h),
  //         submitButton
  //       ],
  //     );
  //   } else if (!correct) {
  //     return Column(
  //       children: [
  //         SizedBox(height: 20.h),
  //         Text("_second_s".tr(args: [_start.toString()]),
  //             style: TextStyle(
  //               fontSize: 13.sp,
  //             )),
  //         submitButton
  //       ],
  //     );
  //   } else {
  //     return const SizedBox.shrink();
  //   }
  // }

  Widget buildPasswordInput() {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        PasswordFormField(
            controller: passwordController, label: "password".tr()),
        SizedBox(height: 20.h),
        PasswordFormField(
            controller: confirmPasswordController,
            label: "confirm_password".tr()),
        SizedBox(height: 20.h),
        Button(
          awaitResponse: awaitResponse,
          press: () async {
            if (confirmPasswordController.text.length == 0) {
              //Todo this logic is implemented everywhere make DRY
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("confirm_your_password_error".tr())),
              );
            }
            if (passwordController.text != confirmPasswordController.text) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("confirmation_is_different_error".tr()))
              );
            }
            if (formKey.currentState!.validate() &&
                passwordController.text == confirmPasswordController.text) {
              setState(() {
                awaitResponse = true;
              });
              await _registration();
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          VerifyPhone()));
              // VerifyPhone();
              // Navigator.pushNamedAndRemoveUntil(
              //   context,
              //   '/main',
              //       (route) => false,
              // );
            }
          },
          text: 'done'.tr(),
        )
      ]);

  }
}
