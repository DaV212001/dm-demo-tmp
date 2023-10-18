import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/services/authorization_service.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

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
  bool awaitResponse = false;
  Future changePassword(String password, String new_password) async {
    var response;
    try {
      UserService service = UserService();
      response = await service.change_Password(password, new_password);
      print("==========response1 ==== ${response.statusCode}");
      if (response.statusCode == 200) {
        // The change Password was successful.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("password_change_successful".tr())),
        );
        AuthService.logout();
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/main',
          (route) => false,
        );
      } else {
        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("password_change_failed".tr())),
        );
      }
    } catch (e) {
      print(e);
      setState(() {
        awaitResponse = false;
      });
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
                  crossAxisAlignment: CrossAxisAlignment.center,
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
                      label: "confirm_new_password".tr(),
                    ),
                    const SizedBox(height: 10),
                    Button(
                      awaitResponse: awaitResponse,
                      press: () async {
                        if (confirmNewPasswordController.text.length == 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content:
                                    Text("confirm_your_password_error".tr())),
                          );
                        }
                        if (newPasswordController.text !=
                            confirmNewPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(
                                    "confirmation_is_different_error".tr())),
                          );
                        }
                        if (formKey.currentState!.validate() &&
                            newPasswordController.text ==
                                confirmNewPasswordController.text) {
                          setState(() {
                            awaitResponse = true;
                          });
                          await changePassword(formerPasswordController.text,
                              newPasswordController.text);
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
