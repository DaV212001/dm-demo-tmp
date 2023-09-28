import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/screens/auth/components/email_phone_number_form_field.dart';
import 'package:e_commerce/screens/auth/components/password_form_field.dart';
import 'package:e_commerce/screens/auth/reset_password_screen0.dart';
import 'package:e_commerce/screens/auth/signup_screen0.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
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

  Future<http.Response> login(String emailOrPhone, String password) async {
    var response;
    try {
      UserService service = UserService();
      response = await service.login(emailOrPhone, password);
      // Check the response status code.
      if (response.statusCode == 200) {
        // The login was successful.
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login successful!')),
        );
      } else {
        // The login failed.
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login failed!')),
        );
      }
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login failed!')),
      );
    }
    return response;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const MainAppBar(title: "Login", hasMainIcons: false,),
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
                    const Icon(
                      Icons.perm_identity_outlined,
                      size: 124.0,
                    ),
                    const Center(child: Text('Login to continue'),),
                    const SizedBox(height: 10),
                    EmailOrPhoneNumberFormField(
                      controller: emailOrPhoneController,
                    ),
                    const SizedBox(height: 10),
                    PasswordFormField(
                      controller: passwordController,
                      label: "Password",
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
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(color: AppColors.grey),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Button(
                      press: () async {
                        if (formKey.currentState!.validate()) {
                          String email_or_phone = emailOrPhoneController.text;
                          String password = passwordController.text;
                          final SharedPreferences shared =
                              await SharedPreferences.getInstance();
                          shared.setString('email', email_or_phone);

                          await login(email_or_phone, password);
                          print('Login Success');
                          String? email = await shared.getString('email');
                          print("Login Screen Email ${email}");
                          Navigator.pushNamedAndRemoveUntil(
                            context, '/main', (route) => false,
                          );
                        }
                      },
                      text: 'Login',
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignupScreen0()));
                      },
                      child: const Text(
                        'Create Account',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    )
                  ],
                ),
              )),
        ));
  }
}
