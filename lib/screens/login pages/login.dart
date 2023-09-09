import 'package:e_commerce/components/Button.dart';
import 'package:e_commerce/screens/login%20pages/reset_password0.dart';
import 'package:e_commerce/screens/login%20pages/signup0.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  //key for form
  bool passwordToogle= true;


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        backgroundColor: Color(0xFFffffff),
        body: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Container(
                padding: const EdgeInsets.only(left: 40, right: 40),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment:CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.perm_identity_outlined,
                        size: 124.0,
                      ),
                      Text('Login to continue'),
                      SizedBox(height:10),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: emailController,
                        decoration: InputDecoration(
                          labelText: "Email",
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.email),

                        ),
                        validator: (value){
                          bool emailValid = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}').hasMatch(value!);

                          if(value!.isEmpty){
                            return "Enter Email";
                          }
                          else if(!emailValid){
                            return "Enter Valid Email";
                          }
                        },
                      ),SizedBox(height:10),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: passwordController,
                        obscureText: passwordToogle,
                        decoration: InputDecoration(
                            labelText: "Password",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.lock),
                            suffixIcon: InkWell(
                              onTap: (){
                                setState(() {
                                  passwordToogle = !passwordToogle;
                                });
                              },
                              child: Icon(passwordToogle?Icons.visibility:Icons.visibility_off),
                            )
                        ),
                        validator: (value){
                          if(value!.isEmpty){
                            return "Enter Password";
                          }else if(passwordController.text.length < 8){
                            return "Password length should not be less than 8";
                          }
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const ResetPassword0()),
                              );
                            },
                            child: Text('Forgot Password?'),
                          ),
                        ],
                      )
                      ,
                      const SizedBox(height:10),
                      Button(press: (){
                        if(formKey.currentState!.validate()){

                          print('success');

                          //Logging in code
                          
                        }
                      },text: 'Login',),
                      TextButton(
                        onPressed: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SignupPage0()));
                        },
                        child: Text('Create Account'),
                      )

                    ],
                  ),
                )

            )
          ],
        )
    );
  }
}
/*
* TextFormField(
                  decoration: InputDecoration(
                      labelText: "Enter your name or email",
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(width: 3, color: Colors.lightBlue),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      // Set border for focused state
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(width: 3, color: Colors.blue),
                        borderRadius: BorderRadius.circular(15),
                      )
                  ),
                  validator: (value){
                    if(value!.isEmpty || ! RegExp(r'^[a-z A-Z]+$').hasMatch(value!)){
                      return "Enter correct name";
                    }else{
                      return null;
                    }
                  },
                ),
                SizedBox(height:10),
                TextFormField(
                  decoration: InputDecoration(
                      labelText: "Enter your password",
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(width: 3, color: Colors.lightBlue),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      // Set border for focused state
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(width: 3, color: Colors.blue),
                        borderRadius: BorderRadius.circular(15),
                      )
                  ),
                  validator: (value){
                    if(value!.isEmpty || ! RegExp(r'^[0-9]{10,13}+$').hasMatch(value!)){
                      return "Enter correct number";
                    }else{
                      return null;
                    }
                  },
                ),
                SizedBox(height:10),
                TextFormField(
                  decoration: InputDecoration(
                      labelText: "Enter your email",
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(width: 3, color: Colors.lightBlue),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      // Set border for focused state
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(width: 3, color: Colors.blue),
                        borderRadius: BorderRadius.circular(15),
                      )
                  ),
                  validator: (value){
                    if(value!.isEmpty || ! RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}').hasMatch(value!)){
                      return "Enter correct email";
                    }else{
                      return null;
                    }
                  },
                ),
* */