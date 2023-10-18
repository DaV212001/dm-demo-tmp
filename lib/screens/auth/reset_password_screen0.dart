import 'package:e_commerce/components/auth/email_phone_number_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/reset_password_screen1.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen0 extends StatefulWidget {
  const ResetPasswordScreen0({super.key});

  @override
  State<ResetPasswordScreen0> createState() => _ResetPasswordScreen0State();
}

class _ResetPasswordScreen0State extends State<ResetPasswordScreen0> {
  final emailController = TextEditingController();
  final codeController = TextEditingController();
  bool awaitResponse = false;

  final formKey = GlobalKey<FormState>();

  bool correct = false;

  @override
  Widget build(BuildContext context) {
    //TODO clean this up like signup 1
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
                      EmailOrPhoneNumberFormField(controller: emailController),
                      const SizedBox(height: 10),
                      Container(
                        child: correct
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text("enter_otp_code".tr()),
                                    TextFormField(
                                        keyboardType:
                                            TextInputType.emailAddress,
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
                                        })
                                  ])
                            : null,
                      ),
                      const SizedBox(height: 10),
                      Container(
                        child: correct
                            ? Button(
                                press: () {
                                  if (formKey.currentState!.validate()) {
                                    print('Code success');

                                    // resetting code
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const ResetPasswordScreen1()));
                                  }
                                },
                                text: 'submit_code'.tr())
                            : Button(
                                press: () {
                                  if (formKey.currentState!.validate()) {
                                    print('Email success');

                                    setState(() {
                                      correct = true;
                                    });
                                  }
                                },
                                text: "submit_email".tr()),
                      )
                    ],
                  ),
                ))
          ],
        ));
  }
}
