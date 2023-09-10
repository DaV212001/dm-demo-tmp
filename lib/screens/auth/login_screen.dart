import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/email_form_field.dart';
import 'package:e_commerce/components/password_form_field.dart';
import 'package:e_commerce/screens/auth/reset_password_screen0.dart';
import 'package:e_commerce/screens/auth/signup_screen0.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(
            color: Colors.black,
          )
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
                  const Text('Login to continue'),
                  const SizedBox(height: 10),
                  EmailFormField(
                    controller: emailController,
                  ),
                  const SizedBox(height: 10),
                  PasswordFormField(
                    controller: passwordController,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const ResetPasswordScreen0()),
                          );
                        },
                        child: const Text('Forgot Password?'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Button(
                    press: () {
                      if (formKey.currentState!.validate()) {
                        print('Success');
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
                    child: const Text('Create Account'),
                  )
                ],
              ),
            )),
    ));
  }
}
