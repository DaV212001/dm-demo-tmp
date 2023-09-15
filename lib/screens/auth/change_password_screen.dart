import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/components/password_form_field.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final formerPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: BackButton(
              onPressed: (){
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
            ),
          title: const Text("Change password",style: TextStyle(color: AppColors.primary),),
        ),
        body: SingleChildScrollView(
          child: Container(
              padding: const EdgeInsets.only(
                left: 40,
                right: 40,
                top: 50,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    PasswordFormField(
                      controller: formerPasswordController,
                      label: "Old password",
                    ),
                    const SizedBox(height: 10),
                    PasswordFormField(
                      controller: newPasswordController,
                      label: "New password",
                    ),

                    const SizedBox(height: 10),
                    Button(
                      press: () {
                        if (formKey.currentState!.validate()) {
                          print('Success');
                        }
                      },
                      text: 'Submit',
                    )
                  ],
                ),
              )),
        ));
  }
}
