import 'dart:async';

import 'package:flutter/material.dart';
import 'package:e_commerce/components/Button.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SignupPage1 extends StatefulWidget {
  SignupPage1({super.key});
  @override
  State<SignupPage1> createState() => _SignupPage1State();

}
String stringResponse='';
Map mapResponse = new Map();
Map dateResponse = new Map();
class _SignupPage1State extends State<SignupPage1> {
  Future apicall() async{
    http.Response response;
    response=await http.get(Uri.parse("https://reqres.in/api/users/2"));
    if(response.statusCode ==200){
      setState(() {
        //stringResponse = response.body;
        mapResponse = json.decode(response.body);
        dateResponse = mapResponse['data'];
      });
    }
  }


  bool correct = false;
  late Timer _timer;
  int _start = 10;
  bool resend = false;
  void startTimer() {
    _start = 10;
    const oneSec = const Duration(seconds: 1);
    _timer = new Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_start == 0) {
          setState(() {
            resend = true;
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }
@override
void initState(){
  apicall();
    startTimer();
    super.initState();
}
  @override
  void dispose(){
    _timer.cancel();
    super.dispose();
  }
    final codeController = TextEditingController();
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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("Enter a code sent to your phone number")
                        ],
                      ),
                      SizedBox(height: 10,),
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
                      ),
                      Container(
                        child: correct==false?
                        Column(
                          children: [
                            Container(

                              child: resend == true
                                  ? Column(children:
                              [
                                Button(press: (){

                                  setState(() {
                                    startTimer();
                                    resend=false;

                                  });
                                  print("Resend");

                                  //Resend in code

                                },text: 'Resend',)
                              ]
                              ): null,
                            )
                          ],
                        ):null,
                      ),
                      Container(
                        child: correct == false
                            ? Column(children:
                        [Text('${_start}'),
                          Button(press: (){
                          if(formKey.currentState!.validate()){


                            print('${codeController.text}');
                            print('${ dateResponse['first_name'].toString()}');
//                            int code = int.parse(codeController.text);
                            String sentCode = dateResponse['first_name'].toString();
                            if(codeController.text==sentCode){
                              setState(() {
                                correct=true;
                              });
                            }
                            //Logging in code

                          }
                        },text: 'Submit',)
                        ]
                        ): const SizedBox.shrink(),
                      )
                      ,
                      SizedBox(height: 20,),
                      Container(
                        child: correct==true?
                        Column(
                          children: [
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
                            const SizedBox(height:20),

                            Button(press: (){
                              if(formKey.currentState!.validate()){


                                print('success');

                                //Logging in code

                              }
                            },text: 'Login',)
                          ],
                        ): const SizedBox.shrink(),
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
class Sign_up0 extends StatelessWidget {
  const Sign_up0({super.key, required this.first_name});
  final first_name;
  String getFn(){
    return first_name;
  }
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
