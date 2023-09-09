import 'package:e_commerce/screens/login%20pages/reset_password1.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/components/Button.dart';

class ResetPassword0 extends StatefulWidget {
  const ResetPassword0({super.key});

  @override
  State<ResetPassword0> createState() => _ResetPassword0State();
}

class _ResetPassword0State extends State<ResetPassword0> {
  final emailController = TextEditingController();
  final codeController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool correct = false;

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
          children: [Container(
              padding: const EdgeInsets.only(left: 40, right: 40),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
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
                        }else{
                          setState(() {
                            correct=true;
                          });
                        }
                      },
                    ),SizedBox(height:10),
                    Container(
                      child: correct==true? Column(
                        children: [
                          TextFormField(
                              keyboardType: TextInputType.emailAddress,
                              controller: codeController,
                              decoration: InputDecoration(
                                labelText: "Code",
                                border: OutlineInputBorder(),
                                prefixIcon: Icon(Icons.numbers),

                              ),
                              validator: (value){


                                if(value!.isEmpty){
                                  return "Code is required";
                                }

                              }
                          )
                        ],
                      ):null,
                    ),
                    SizedBox(height:10),
                    Container(
                      child: correct==false ? Column(
                        children: [
                          Button(press: (){
                            if(formKey.currentState!.validate()){
                              print('success');

                              print('${codeController.text}');
                              int code = int.parse(codeController.text);
                              if(correct){
                                correct==true;
                              }
                              // resetting code


                            }
                          },text: 'Submit Email')
                        ],
                      ):Column(
                        children: [
                          Button(press: (){
                            if(formKey.currentState!.validate()){
                              print('success');

                              // resetting code
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ResetPassword1()));



                            }
                          },text: 'Submit Code')
                        ],
                      ),
                    )
                  ],
                ),
              )

          )],
        )
    );
  }
}
