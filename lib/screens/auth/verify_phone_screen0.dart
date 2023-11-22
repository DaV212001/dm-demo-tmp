import 'dart:async';
import 'dart:convert';

import 'package:e_commerce/screens/auth/verify_phone_screen1.dart';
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

class VerifyPhone0 extends StatefulWidget {
  bool resetPassword;
  VerifyPhone0({super.key, required this.resetPassword});

  @override
  State<VerifyPhone0> createState() => _VerifyPhone0State();
}

class _VerifyPhone0State extends State<VerifyPhone0> {
  final formKey = GlobalKey<FormState>();
  final codeController = TextEditingController();
  final phoneNumberController = TextEditingController();
  bool incorrect = false;
  late Timer _timer;
  int _start = 60;
  bool resend = false;
  bool awaitResponse = false;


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
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "phone_number".tr(),
                        style: TextStyle(
                          fontSize: isTablet ? 13.sp : 15.sp,
                        ),
                      ),
                      SizedBox(
                          height: 20.h
                      ),
                      PhoneFormField(controller: phoneNumberController),
                      SizedBox(
                        height: 20.h
                      ),
                      Button(
                        awaitResponse: awaitResponse,
                        text: 'submit'.tr(),
                        press: () async {
                          setState(() {
                            awaitResponse = true;
                          });
                          var response = await UserService.resendOtp(phoneNumberController.text);
                          final jsonData = json.decode(response!.body);
                          print("jsonData ${jsonData['message']}");
                          if(jsonData["message"] == "Successfully sent"){
                            print("jsonData ${jsonData['message']}");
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
                            setState(() {
                              awaitResponse = false;
                            });

                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        VerifyPhone1(phone: phoneNumberController.text,
                                          resetPassword: widget.resetPassword,)));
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
                        },
                      )
                    ],
                  ),
                ))
          ],
        ));
  }


}
