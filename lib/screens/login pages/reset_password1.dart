import 'package:e_commerce/components/Button.dart';
import 'package:flutter/material.dart';

class ResetPassword1 extends StatefulWidget {
  const ResetPassword1({super.key});

  @override
  State<ResetPassword1> createState() => _ResetPassword1State();
}

class _ResetPassword1State extends State<ResetPassword1> {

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
                      SizedBox(height:10),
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
                      )
                      ,
                      const SizedBox(height:10),
                      Button(press: (){
                        if(formKey.currentState!.validate()){

                          print('success');

                          //Logging in code

                        }
                      },text: 'Reset',)


                    ],
                  ),
                )

            )
          ],
        )
    );
  }
}