import 'dart:convert';
import 'dart:math';

import 'package:e_commerce/components/auth/code_form_field.dart';
import 'package:e_commerce/components/auth/email_phone_number_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/reset_password_screen1.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

import '../../components/auth/password_form_field.dart';
import '../../components/phone_form_field.dart';
import '../../services/user_service.dart';
import '../../theme/app_theme.dart';

class ResetPasswordScreen0 extends StatefulWidget {
  const ResetPasswordScreen0({super.key});

  @override
  State<ResetPasswordScreen0> createState() => _ResetPasswordScreen0State();
}

class _ResetPasswordScreen0State extends State<ResetPasswordScreen0> {
  final phoneNumberController = TextEditingController();
  final codeController = TextEditingController();
  bool _isLoading = false;

  final formKey = GlobalKey<FormState>();

  bool phoneCorrect = false;
  bool isLoading = false;
  bool resend = false;
  bool correctOtp = false;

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
        _isLoading = false;
        phoneCorrect = false;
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
        _isLoading = false;
        resend = true;
      });
      print(e);
    }
  }
  @override
  Widget build(BuildContext context) {
    //TODO clean this up like signup 1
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
                      PhoneFormField(controller: phoneNumberController),
                      SizedBox(height: 20.h),
                      Container(
                        child: phoneCorrect
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                    Text(
                                      "enter_otp_code".tr(),
                                      style: TextStyle(
                                        fontSize: isTablet ? 13.sp : 15.sp,
                                      ),
                                    ),
                                    SizedBox(height: 5.h),
                                    CodeFormField(controller: codeController),
                                  ])
                            : null,
                      ),
                      SizedBox(height: 20.h),
                      Container(
                        child: phoneCorrect == false ? submitPhone():SizedBox.shrink(),
                      ),
                      Container(
                        child: phoneCorrect == true && resend == false ? submitCode():SizedBox.shrink(),
                      ),
                      Container(
                        child: phoneCorrect == true && resend == true ? resendBtn():SizedBox.shrink(),
                      )
                    ],
                  ),
                ))
          ],
        ));
  }
  Future<bool> resendBtnOnPressed() async {
    final bool isTablet = ScreenUtils.isTablet(context);
    setState(() {
      _isLoading = true;
    });
    var response = await resendOTP(phoneNumberController.text);
    final jsonData = json.decode(response!.body);
    print(jsonData);
    if(jsonData["message"] == "OTP has been sent"){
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
        _isLoading = false;
        phoneCorrect = true;
        resend = false;
      });
      return true;
    }else{
      setState(() {
        _isLoading = false;
        phoneCorrect = false;
        resend = true;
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
      return false;
    }
  }
  Future<bool> submitCodeOnPressed() async {
    final bool isTablet = ScreenUtils.isTablet(context);
    setState(() {
      _isLoading = true;
    });

    var response = await verifyPhone(phoneNumberController.text!, codeController.text);
    final jsonData = json.decode(response!.body);
    print("jsonData ${jsonData['message']}");
    print(jsonData);
    print(jsonData["message"]);
    print("response?.statusCode ${response?.statusCode}");
    print("jsonData = $jsonData");
    if(response?.statusCode == 200 && jsonData["message"] == "User verified successfully"){
      setState(() {
        _isLoading = false;
        resend = false;
        correctOtp = true;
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
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) =>
                ResetPasswordScreen1(
                    phone: phoneNumberController.text,
                    otp: codeController.text
                )),
      );
      return true;
    }else{
      setState(() {
        _isLoading = false;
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
      return false;
    }

  }
  Widget submitPhone(){
    final bool isTablet = ScreenUtils.isTablet(context);
    return Button(
        awaitResponse: _isLoading,
        press: () async {
          if (formKey.currentState!.validate()) {
            await resendBtnOnPressed();

          }
        },
        text: "submit_phone".tr());
  }
  Widget submitCode(){
    final bool isTablet = ScreenUtils.isTablet(context);
    return Button(
        awaitResponse: _isLoading,
        press: () async {
          print("buildResendButtonOrCountdown");
          if (formKey.currentState!.validate()) {
     await submitCodeOnPressed();


            // Logging in code
          }
        },
        text: 'submit_code_here'.tr());
  }

  Widget resendBtn(){
    final bool isTablet = ScreenUtils.isTablet(context);
    return Button(
        awaitResponse: _isLoading,
        press: () async {
          if (formKey.currentState!.validate()) {
            var response = await resendBtnOnPressed();
          }
        },
        text: 'resend'.tr());
  }
}
