import 'dart:convert';

import 'package:e_commerce/components/auth/email_phone_number_form_field.dart';
import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/signup_screen0.dart';
import 'package:e_commerce/screens/auth/verify_phone_screen0.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailOrPhoneController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form
  bool passwordToggle = true;
  bool awaitResponse = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> login(String emailOrPhone, String password) async {
    try {
      final UserService service = UserService();
      final response = await service.login(emailOrPhone, password);
      final jsonData = json.decode(response.body);

      print("jsonData ${jsonData['message']}");
      print(jsonData);

      if (jsonData["message"] == "The user is not verified") {
        _handleNotVerifiedUser();
      } else if (jsonData["message"] ==
          "The provided credentials are incorrect.") {
        _handleIncorrectCredentials();
      } else if (jsonData["message"] == "Login Successfully") {
        _handleLoginSuccess();
      } else {
        _handleLoginFailure(jsonData["message"]);
      }
    } catch (e) {
      print(e);
      _handleLoginFailure(e.toString());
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

  void _handleNotVerifiedUser() {
    final bool isTablet = ScreenUtils.isTablet(context);
    final ThemeData theme = Theme.of(context);
    setState(() {
      awaitResponse = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        closeIconColor: Colors.white,
        showCloseIcon: true,
        duration: Duration(seconds: 60),
        content: Text(
          'verify_account'.tr(),
          style:
              isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
        ),
        action: SnackBarAction(
          label: 'verify_account'.tr(),
          textColor: theme.primaryColor,
          backgroundColor: theme.cardColor,
          onPressed: () {
            pushNewScreen(
              context,
              screen: VerifyPhone0(resetPassword: true),
              withNavBar: false,
              pageTransitionAnimation: PageTransitionAnimation.cupertino,
            );
          },
        ),
      ),
    );
  }

  void _handleIncorrectCredentials() {
    final failedSnackBar = _buildSnackBar('invalid_credentials'.tr());
    setState(() {
      awaitResponse = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(failedSnackBar);
  }

  void _handleLoginSuccess() {
    final successSnackBar = _buildSnackBar('login_successful'.tr());
    setState(() {
      awaitResponse = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(successSnackBar);
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/main',
      (route) => false,
    );
  }

  void _handleLoginFailure(String message) {
    setState(() {
      awaitResponse = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(_buildSnackBar(message));
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "login".tr(),
          hasMainIcons: false,
        ),
        body: SingleChildScrollView(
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
                    Icon(
                      Icons.perm_identity_outlined,
                      size: 100.sp,
                    ),
                    Text(
                      'login_to_continue'.tr(),
                      style: TextStyle(fontSize: 20.sp),
                    ),
                    SizedBox(height: 10.h),
                    EmailOrPhoneNumberFormField(
                      controller: emailOrPhoneController,
                    ),
                    SizedBox(height: 20.h),
                    PasswordFormField(
                      controller: passwordController,
                      label: "password".tr(),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            pushNewScreen(
                              context,
                              screen: VerifyPhone0(resetPassword: true),
                              withNavBar: false,
                              pageTransitionAnimation:
                                  PageTransitionAnimation.cupertino,
                            );
                          },
                          child: Text(
                            'forgot_password'.tr(),
                            style: TextStyle(
                                color: theme.colorScheme.secondaryContainer,
                                fontSize: 13.sp),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Button(
                      awaitResponse: awaitResponse,
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            awaitResponse = true;
                          });
                          var ep = emailOrPhoneController.text;
                          if (ep.startsWith("0")) {
                            ep = "251" + ep.substring(1);
                          }
                          print("======================");
                          print(ep);
                          await login(ep,
                              passwordController.text);
                        }
                      },
                      text: 'login'.tr(),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignupScreen0()));
                      },
                      child: Text(
                        'create_account'.tr(),
                        style: TextStyle(
                            color: theme.primaryColor, fontSize: 15.sp),
                      ),
                    )
                  ],
                ),
              )),
        ));
  }
}
