import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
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
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(title: "reset_password".tr(), hasMainIcons: false),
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
                          label: "password".tr()),
                      const SizedBox(height: 10),
                      PasswordFormField(
                          controller: confirmPasswordController,
                          label: "confirm_password".tr()),
                      const SizedBox(height: 10),
                      Button(
                        press: () {
                          if (confirmPasswordController.text.length == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content:
                                      Text("confirm_your_password_error".tr())),
                            );
                          }
                          if (passwordController.text !=
                              confirmPasswordController.text) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(
                                      "confirmation_is_different_error".tr())),
                            );
                          }
                          if (formKey.currentState!.validate() &&
                              passwordController.text ==
                                  confirmPasswordController.text) {
                            print('success');
                            //Logging in code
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
