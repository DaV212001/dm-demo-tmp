import 'dart:convert';

import 'package:e_commerce/components/auth/email_phone_number_form_field.dart';
import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/reset_password_screen0.dart';
import 'package:e_commerce/screens/auth/signup_screen0.dart';
import 'package:e_commerce/screens/auth/verify_phone_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  Future<http.Response> login(String emailOrPhone, String password) async {
    ThemeData theme = Theme.of(context);
    var response;
    final bool isTablet = ScreenUtils.isTablet(context);
    SnackBar success = SnackBar(
        content: Text(
      'login_successful'.tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    SnackBar failed = SnackBar(
        content: Text(
      "login_failed".tr(),
      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle,
    ));
    try {
      UserService service = UserService();
      response = await service.login(emailOrPhone, password);
      // Check the response status code.
      final jsonData = json.decode(response.body);
      print("jsonData ${jsonData['message']}");
      print(jsonData);
      print(jsonData["message"]);
      if(jsonData["message"] == "The user is not verified"){
        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            closeIconColor: Colors.white,
            showCloseIcon: true,
            duration: Duration(
              seconds: 60
            ),
            content: Text('verify_account'.tr(),
                style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle),
            action: SnackBarAction(
              label: 'verify_account'.tr(),//Todo localization
              textColor: theme.primaryColor,
              backgroundColor: theme.cardColor,
              onPressed: () {
                pushNewScreen(
                  context,
                  screen: VerifyPhone(),
                  withNavBar: false,
                  pageTransitionAnimation: PageTransitionAnimation.cupertino,
                );
              },
            ),
          ),
        );
      }
      else if(jsonData["message"] == "The provided credentials are incorrect."){
        print(jsonData["message"]);
        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(failed);
        return response;
      }
      else if(jsonData["message"] == "Login Successfully"){

        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(success);


      }
      else {
        // The login failed.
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
    return response;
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
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ResetPasswordScreen0()),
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
                          String email_or_phone = emailOrPhoneController.text;
                          String password = passwordController.text;
                          final SharedPreferences shared =
                              await SharedPreferences.getInstance();
                          shared.setString('email', email_or_phone);

                          var response = await login(email_or_phone, password);
                          final jsonData = json.decode(response.body);
                          print("jsonData ${jsonData['message']}");
                          print(jsonData);
                          if(jsonData["message"] == "The user is not verified"){
                            print(jsonData["message"]);
                          }
                          else if(jsonData["message"] == "Login Successfully"){

                            setState(() {
                              awaitResponse = false;

                            });

                            print('login_success'.tr());
                            String? email = await shared.getString('email');
                            print("Login Screen Email ${email}");
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/main',
                                  (route) => false,
                            );


                          }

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
