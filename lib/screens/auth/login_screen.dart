import 'package:e_commerce/components/auth/email_phone_number_form_field.dart';
import 'package:e_commerce/components/auth/password_form_field.dart';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/reset_password_screen0.dart';
import 'package:e_commerce/screens/auth/signup_screen0.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailOrPhoneController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form
  bool passwordToggle = true;
  bool awaitResponse = false;


  Future<http.Response> login(String emailOrPhone, String password) async {
    var response;
    try {
      UserService service = UserService();
      response = await service.login(emailOrPhone, password);
      // Check the response status code.
      if (response.statusCode == 200) {
        // The login was successful.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('login_successful'.tr())),
        );
      } else {
        // The login failed.
        setState(() {
          awaitResponse = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("login_failed".tr())),
        );
      }
    } catch (e) {
      print(e);
      setState(() {
        awaitResponse = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("login_failed".tr())),
      );
    }
    return response;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
        appBar: MainAppBar(
          title: "login".tr(),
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
                    const Icon(
                      Icons.perm_identity_outlined,
                      size: 124.0,
                    ),
                    Text('login_to_continue'.tr()),
                    const SizedBox(height: 10),
                    EmailOrPhoneNumberFormField(
                      controller: emailOrPhoneController,
                    ),
                    const SizedBox(height: 10),
                    PasswordFormField(
                      controller: passwordController,
                      label: "password".tr(),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ResetPasswordScreen0()),
                            );
                          },
                          child: Text(
                            'forgot_password'.tr(),
                            style: TextStyle(
                                color: theme.colorScheme.secondaryContainer),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Button(
                      awaitResponse: awaitResponse,
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          setState(() {
                            awaitResponse = true;
                          });
                          String email_or_phone = emailOrPhoneController.text;
                          String password = passwordController.text;
                          final SharedPreferences shared =
                              await SharedPreferences.getInstance();
                          shared.setString('email', email_or_phone);

                          await login(email_or_phone, password);
                          print('login_success'.tr());
                          String? email = await shared.getString('email');
                          print("Login Screen Email ${email}");
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/main',
                            (route) => false,
                          );
                        }
                      },
                      text: 'login'.tr(),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignupScreen0()));
                      },
                      child: Text(
                        'create_account'.tr(),
                        style: TextStyle(color: theme.primaryColor),
                      ),
                    )
                  ],
                ),
              )),
        ));
  }
}
