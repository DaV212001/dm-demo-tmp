import 'dart:async';
import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

import '../../components/auth/code_form_field.dart';
import '../../components/button.dart';
import '../../components/main_app_bar.dart';
import '../../components/phone_form_field.dart';
import '../../services/user_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/screen_utils.dart';
import '../user/post_login_user_screen.dart';

class VerifyPhone extends StatefulWidget {
  const VerifyPhone({super.key});

  @override
  State<VerifyPhone> createState() => _VerifyPhoneState();
}

class _VerifyPhoneState extends State<VerifyPhone> {
  final formKey = GlobalKey<FormState>();
  final codeController = TextEditingController();
  final phoneNumberController = TextEditingController();
  bool incorrect = false;
  late Timer _timer;
  int _start = 60;
  bool resend = false;
  bool awaitResponse = false;
  Future<http.Response?> resendOTP(String phone) async {
    print(phone);
    final bool isTablet = ScreenUtils.isTablet(context);

    try {
      UserService service = UserService();
      var response = await service.resendOtp(
          phone!
      );
      print(response.body);
      return response;
    } catch (e) {
      setState(() {
        awaitResponse = false;
        incorrect = true;
        resend = true;
      });
      print(e);
    }
  }
  Future<http.Response?> verifyPhone(String phone,String otp) async {
    print(otp);
    final bool isTablet = ScreenUtils.isTablet(context);

    try {
      UserService service = UserService();
      var response = await service.verifyPhone(
          phone!, otp
      );
      final jsonData = json.decode(response.body);
      print("jsonData ${jsonData['message']}");
      print(jsonData);
      print(jsonData["message"]);
      return response;
    } catch (e) {
      setState(() {
        awaitResponse = true;
        incorrect = false;
        resend = false;
      });
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return Scaffold(
        appBar: MainAppBar(title: "verify".tr(), hasMainIcons: false),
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
                      Text(
                        "enter_otp_code".tr(),
                        style: TextStyle(
                          fontSize: isTablet ? 13.sp : 15.sp,
                        ),
                      ),
                      PhoneFormField(controller: phoneNumberController),
                      SizedBox(
                        height: 20.h
                      ),
                      CodeFormField(controller: codeController),
                      SizedBox(
                          height: 20.h
                      ),
                      buildResendButtonOrCountdown(),
                      SizedBox(
                          height: 20.h
                      ),
                      Button(
                        text: "Verify later",
                        press: (){
                          Navigator.of(context).pop();
                        },
                      )
                    ],
                  ),
                ))
          ],
        ));
  }

  Widget buildResendButtonOrCountdown() {
    ThemeData theme = Theme.of(context);
    final bool isTablet = ScreenUtils.isTablet(context);
    if(incorrect == false && resend == false){
      return Button(
        awaitResponse: awaitResponse,
        press: () async {
          print("buildResendButtonOrCountdown");
          if (formKey.currentState!.validate()) {
            setState(() {
              awaitResponse = true;
            });

            var response = await verifyPhone(phoneNumberController.text!, codeController.text);
            final jsonData = json.decode(response!.body);
            print("jsonData ${jsonData['message']}");
            print(jsonData);
            print(jsonData["message"]);
            if(response?.statusCode == 200 && jsonData["message"] == "User verified successfully"){
              setState(() {
                awaitResponse = false;
                incorrect = false;
                resend = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  closeIconColor: Colors.white,
                  showCloseIcon: true,
                  duration: Duration(
                      seconds: 3
                  ),
                  content: Text('verified_success'.tr(),
                      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle),
                ),
              );
              Navigator.of(context).pop();
            }else{
              setState(() {
                awaitResponse = false;
                incorrect = true;
                resend = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  closeIconColor: Colors.white,
                  showCloseIcon: true,
                  duration: Duration(
                      seconds: 3
                  ),
                  content: Text('verified_failed'.tr(),
                      style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle),
                ),
              );
            }



            // Logging in code
          }
        },
        text: 'submit'.tr(),
      );
    }else if (incorrect == true && resend == true) {
      return Column(
        children: [
          Button(
            awaitResponse: awaitResponse,
            press: () async {
              setState(() {
                awaitResponse = true;
              });
              var response = await resendOTP(phoneNumberController.text);
              final jsonData = json.decode(response!.body);
              print("jsonData ${jsonData['message']}");
              print(jsonData);
              print(jsonData["message"]);
              if(response?.statusCode == 200 && jsonData["message"] == "OTP has been sent"){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    closeIconColor: Colors.white,
                    showCloseIcon: true,
                    duration: Duration(
                        seconds: 3
                    ),
                    content: Text('OTP has been sent'.tr(),
                        style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle),
                  ),
                );
                print("resendOTP");
                setState(() {
                  awaitResponse = false;
                  incorrect = false;
                  resend = false;
                });

              }else{
                setState(() {
                  awaitResponse = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    closeIconColor: Colors.white,
                    showCloseIcon: true,
                    duration: Duration(
                        seconds: 3
                    ),
                    content: Text('Error'.tr(),
                        style: isTablet ? AppTheme.snackBarStyleTablet : AppTheme.snackBarStyle),
                  ),
                );
              }

              print("resend".tr());
              // Resend in code
            },
            text: 'resend'.tr(),
          )
        ],
      );
    } else {
      return const SizedBox.shrink();
    }
  }

}
