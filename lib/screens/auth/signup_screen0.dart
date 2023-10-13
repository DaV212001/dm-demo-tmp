import 'package:e_commerce/components/auth/name_form_field.dart';
import 'package:e_commerce/components/phone_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/signup_screen1.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../components/auth/email_from_field.dart';

class SignupScreen0 extends StatefulWidget {
  const SignupScreen0({super.key});

  @override
  State<SignupScreen0> createState() => _SignupScreen0State();
}

class _SignupScreen0State extends State<SignupScreen0> {
  late User personModel;
  final UserService service = UserService();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(title: "create_account".tr(), hasMainIcons: false),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        NameFormField(
                          controller: firstNameController,
                          nameType: "first".tr(),
                        ),
                        const SizedBox(width: 10),
                        NameFormField(
                          controller: lastNameController,
                          nameType: "last".tr(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    EmailFormField(
                      controller: emailController,
                    ),
                    const SizedBox(height: 20),
                    PhoneFormField(controller: phoneNumberController),
                    SizedBox(height: 20),
                    Button(
                      awaitResponse: false,
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          User user = User(
                              firstName: firstNameController.text,
                              lastName: lastNameController.text,
                              email: emailController.text,
                              phone: phoneNumberController.text);
                          //Send the form to the second sign up page for authentication and password generation.
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      SignupScreen1(user: user)));
                        }
                      },
                      text: 'signup'.tr(),
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
