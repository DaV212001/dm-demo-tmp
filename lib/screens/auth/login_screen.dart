import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/components/email_phone_number_form_field.dart';
import 'package:e_commerce/screens/auth/components/password_form_field.dart';
import 'package:e_commerce/screens/auth/reset_password_screen0.dart';
import 'package:e_commerce/screens/auth/signup_screen0.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form
  bool passwordToggle = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: const Text("Create Account",style: TextStyle(color: AppColors.primary),),
            leading: BackButton(
              onPressed: (){
                Navigator.of(context).pop();
              },
              color: AppColors.primary,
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
                  EmailOrPhoneNumberFormField(
                    controller: emailController,
                  ),
                  const SizedBox(height: 10),
                  PasswordFormField(controller: passwordController,
                    label: "Password",),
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
                        child: const Text('Forgot Password?', style: TextStyle(color: AppColors.grey),),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Button(
                    press: () async {
                      if (formKey.currentState!.validate()) {
                         final SharedPreferences shared = await SharedPreferences.getInstance();
                         shared.setString('email', emailController.text);

                        print('Login Success');
                        String? email = await shared.getString('email');
                        print("Login Screen Email ${email}");
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MainLayoutScreen()));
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
                    child: const Text('Create Account', style: TextStyle(color:AppColors.primary),),
                  )
                ],
              ),
            )),
    ));
  }

}
