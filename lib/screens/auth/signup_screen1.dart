import 'dart:async';
import 'dart:convert';

import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/components/password_form_field.dart';
import 'package:e_commerce/screens/user/post_login_user_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SignupScreen1 extends StatefulWidget {
  final String firstName, lastName, email, phoneNumber;

  const SignupScreen1(
      {super.key,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.phoneNumber});

  @override
  State<SignupScreen1> createState() => _SignupScreen1State();
}

class _SignupScreen1State extends State<SignupScreen1> {
  String stringResponse = '';
  Map mapResponse = {};
  Map dateResponse = {};

  late User user;

  Future apiCall() async {
    http.Response response;
    response = await http.get(Uri.parse("https://reqres.in/api/users/2"));
    if (response.statusCode == 200) {
      setState(() {
        //stringResponse = response.body;
        mapResponse = json.decode(response.body);
        dateResponse = mapResponse['data'];
      });
    }
  }

  bool correct = false;
  late Timer _timer;
  int _start = 60;
  bool resend = false;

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
    try {
      String firstName = widget.firstName;
      String lastName = widget.lastName;
      String email = widget.email;
      String phone = widget.phoneNumber;
      String password = passwordController.text;
      user = User(
          firstName: firstName,
          lastName: lastName,
          email: email,
          phone: phone,
          password: password);

      UserService service = UserService();
      var response = await service.registeration(user);
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("registration_successful".tr())),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("registration_failed".tr())),
        );
      }
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("registration_failed".tr())),
      );
    }
    return null;
  }

  @override
  void initState() {
    apiCall();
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
  final UserService service = UserService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(title: "set_password".tr(), hasMainIcons: false),
        body: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Container(
                padding: const EdgeInsets.only(left: 40, right: 40),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("enter_otp_code".tr()),
                      const SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          //Later change this to number only
                          controller: codeController,
                          decoration: InputDecoration(
                            labelText: "code".tr(),
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.numbers),
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "code_is_required".tr();
                            }
                            return null;
                          }),
                      buildResendButtonOrCountdown(),
                      const SizedBox(
                        height: 20,
                      ),
                      buildPasswordInput()
                    ],
                  ),
                ))
          ],
        ));
  }

  Widget buildResendButtonOrCountdown() {
    Button submitButton = Button(
      press: () {
        if (formKey.currentState!.validate()) {
          String sentCode = dateResponse['first_name'].toString();
          if (codeController.text == sentCode) {
            setState(() {
              correct = true;
            });
          }
          // Logging in code
        }
      },
      text: 'submit'.tr(),
    );
    if (!correct && resend) {
      return Column(
        children: [
          Button(
            press: () {
              apiCall();
              setState(() {
                startTimer();
                resend = false;
              });
              print("resend".tr());
              // Resend in code
            },
            text: 'resend'.tr(),
          ),
          submitButton
        ],
      );
    } else if (!correct) {
      return Column(
        children: [
          const SizedBox(height: 10,),
          Text("_second_s".tr(args: [_start.toString()])),
          submitButton
        ],
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget buildPasswordInput() {
    if (correct) {
      return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
        PasswordFormField(controller: passwordController, label: "Password"),
        const SizedBox(height: 20),
        PasswordFormField(controller: confirmPasswordController, label: "Confirm Password"),
        const SizedBox(height: 20),
        Button(
          press: () async {
            if(confirmPasswordController.text.length==0){
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please confirm your password.")),
              );
            }
            if(passwordController.text != confirmPasswordController.text){
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please check your password and confirm password.")),
              );
            }
            if (formKey.currentState!.validate() &&
                passwordController.text == confirmPasswordController.text) {
              await _registration();
              PostLoginUserScreen();
              Navigator.pushNamedAndRemoveUntil(
                context, '/main', (route) => false,
              );
            }
          },
          text: 'done'.tr(),
        )
      ]);
    } else {
      return const SizedBox.shrink();
    }
  }
}
