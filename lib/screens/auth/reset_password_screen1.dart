import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/components/password_form_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen1 extends StatefulWidget {
  const ResetPasswordScreen1({super.key});

  @override
  State<ResetPasswordScreen1> createState() => _ResetPasswordScreen1State();
}

class _ResetPasswordScreen1State extends State<ResetPasswordScreen1> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  MainAppBar(title: "reset_password".tr(), hasMainIcons: false),
        backgroundColor: const Color(0xFFffffff),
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
                      const SizedBox(height: 10),
                      PasswordFormField(
                        controller: passwordController,
                        label: "password".tr(),),
                      const SizedBox(height: 10),
                      Button(press: () {
                        if (formKey.currentState!.validate()) {
                          print('success');
                          //Logging in code
                        }
                      }, text: 'reset'.tr(),)
                    ],
                  ),
                )
            )
          ],
        )
    );
  }
}