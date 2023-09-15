import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/components/email_phone_number_form_field.dart';
import 'package:e_commerce/screens/auth/reset_password_screen1.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen0 extends StatefulWidget {
  const ResetPasswordScreen0({super.key});

  @override
  State<ResetPasswordScreen0> createState() => _ResetPasswordScreen0State();
}

class _ResetPasswordScreen0State extends State<ResetPasswordScreen0> {
  final emailController = TextEditingController();
  final codeController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool correct = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text("Reset Password",style: TextStyle(color: AppColors.primary),),
            leading: BackButton(
              onPressed: (){
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
            )
        ),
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
                      const Icon(
                        Icons.perm_identity_outlined,
                        size: 124.0,
                      ),
                      const Text('Login to continue'),
                      const SizedBox(height: 10),
                      EmailOrPhoneNumberFormField(controller: emailController),
                      const SizedBox(height: 10),
                      Container(
                        child: correct == true
                            ? Column(
                                children: [
                                  TextFormField(
                                      keyboardType: TextInputType.emailAddress,
                                      controller: codeController,
                                      decoration: const InputDecoration(
                                        labelText: "Code",
                                        border: OutlineInputBorder(),
                                        prefixIcon: Icon(Icons.numbers),
                                      ),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Code is required";
                                        }
                                        return null;
                                      })
                                ],
                              )
                            : null,
                      ),
                      const SizedBox(height: 10),
                      Container(
                        child: correct == false
                            ? Column(
                                children: [
                                  Button(
                                      press: () {
                                        if (formKey.currentState!.validate()) {
                                          print('success');
                                          print(codeController.text);
                                          if (correct) {
                                            correct == true;
                                          }
                                          // resetting code
                                        }
                                      },
                                      text: 'Submit Email')
                                ],
                              )
                            : Column(
                                children: [
                                  Button(
                                      press: () {
                                        if (formKey.currentState!.validate()) {
                                          print('success');

                                          // resetting code
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      const ResetPasswordScreen1()));
                                        }
                                      },
                                      text: 'Submit Code')
                                ],
                              ),
                      )
                    ],
                  ),
                ))
          ],
        ));
  }
}
