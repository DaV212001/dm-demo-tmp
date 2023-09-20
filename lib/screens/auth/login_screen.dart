import 'dart:convert';

import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/components/email_phone_number_form_field.dart';
import 'package:e_commerce/screens/auth/components/password_form_field.dart';
import 'package:e_commerce/screens/auth/reset_password_screen0.dart';
import 'package:e_commerce/screens/auth/signup_screen0.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../../models/user.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email_or_phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>(); //key for form
  bool passwordToggle = true;

  Future<String> getAccessToken(String email_or_phone, String password) async {
    try{
      print("loggin in");
      final response = await http.post(
        Uri.parse("https://api.digitalmerkato.co/api/login"),
        body: {
          'email_or_phone': email_or_phone,
          'password': password,
        },
      );

      // Check the response status code.
      if (response.statusCode == 200) {
        // The login was successful.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login successful!')),
        );
        //final access_token = jsonDecode(response.body)['access_token'];
        print('====token1========${jsonDecode(response.body)['token']}');
        var access_token = jsonDecode(response.body)['token'];
        User.token = access_token;
        final SharedPreferences shared = await SharedPreferences.getInstance();
        shared.setString('access_token', access_token);
        return "access_token";
      } else {
        // The login failed.
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed!')),
        );
      }
    }catch(e){
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login failed!')),
      );
    }
    return "access_token";
  }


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
                    controller: email_or_phoneController,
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
                        String email_or_phone = email_or_phoneController.text;
                        String password = passwordController.text;
                         final SharedPreferences shared = await SharedPreferences.getInstance();
                         shared.setString('email', email_or_phone);

                        await getAccessToken(email_or_phone,password);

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
