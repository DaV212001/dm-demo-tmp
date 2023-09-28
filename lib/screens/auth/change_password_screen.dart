import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/components/password_form_field.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../main_layout_screen.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final formerPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form
  Future changePassword(String password, String new_password) async{
    var response;
    try{
      UserService service = UserService();
      response = await service.change_Password(password, new_password);
      print("==========response1 ==== ${response.statusCode}");
      if (response.statusCode == 200) {
        // The login was successful.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("password_change_successful".tr())),
        );
        final SharedPreferences shared =
        await SharedPreferences.getInstance();
        shared.remove('email');
        await shared.clear();
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/main',
          (route) => false,
        );
      } else {
        // The login failed.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("password_change_failed".tr())),
        );
      }
    }catch(e){
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("password_change_error_url".tr())),
      );
    }
    return response;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          title: "change_password".tr(),
          hasMainIcons: false,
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    PasswordFormField(
                      controller: formerPasswordController,
                      label: "old_password".tr(),
                    ),
                    const SizedBox(height: 10),
                    PasswordFormField(
                      controller: newPasswordController,
                      label: "new_password".tr(),
                    ),
                    const SizedBox(height: 20),
                    PasswordFormField(
                      controller: confirmNewPasswordController,
                      label: "Confirm New password",
                    ),

                    const SizedBox(height: 10),
                    Button(
                      press: () async {
                        if(newPasswordController.text != confirmNewPasswordController.text){
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please check your password and confirm password.")),
                          );
                        }
                        if(confirmNewPasswordController.text.length==0){
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please confirm your password.")),
                          );
                        }
                        if (formKey.currentState!.validate() &&
                            newPasswordController.text == confirmNewPasswordController.text) {
                          await changePassword(formerPasswordController.text,newPasswordController.text);
                        }
                      },
                      text: 'submit'.tr(),
                    )
                  ],
                ),
              )),
        ));
  }
}
