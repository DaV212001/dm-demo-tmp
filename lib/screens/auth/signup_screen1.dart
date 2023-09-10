import 'dart:async';
import 'dart:convert';
import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/components/password_form_field.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SignupScreen1 extends StatefulWidget {
  var first_name,last_name,email,phone_number,country,city;
  SignupScreen1({Key? mykey, this.first_name,this.last_name,
    this.email,this.phone_number,this.country,this.city}):super(key:mykey);

  @override
  State<SignupScreen1> createState() => _SignupScreen1State();
}


class _SignupScreen1State extends State<SignupScreen1> {

  String stringResponse = '';
  Map mapResponse = new Map();
  Map dateResponse = new Map();

  Future apicall() async {
    http.Response response;
    response = await http.get(Uri.parse("https://reqres.in/api/users/2"));
    if (response.statusCode == 200) {
      setState(() {
        //stringResponse = response.body;
        mapResponse = json.decode(response.body);
        dateResponse = mapResponse['data'];
      });
    }
  }

  bool correct = false;
  late Timer _timer;
  int _start = 60;
  bool resend = false;

  void startTimer() {
    _start = 60;
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic( oneSec,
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
  void initState() {
    apicall();
    startTimer();
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  final codeController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  late User personModel;
  final UserService service = UserService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text("Set password",style: TextStyle(color: AppColors.primary),),
          leading: BackButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            color: AppColors.primary,
          ),
        ),
        backgroundColor: const Color(0xFFffffff),
        body: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Text(' ${widget.first_name} ${widget.last_name} ${widget.email} ${widget.phone_number}'
                ' ${widget.country} ${widget.city} '),
            Container(
                padding: const EdgeInsets.only(left: 40, right: 40),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("Enter a code sent to your phone number")
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          controller: codeController,
                          decoration: const InputDecoration(
                            labelText: "Code",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.numbers),
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Code is required";
                            }
                            return null;
                          }),
                      Container(
                        child: correct == false ? Column(
                              children: [
                                Container(
                                  child: resend == true ? Column(children: [
                                          Button(
                                            press: () {
                                              apicall();
                                              setState(() {
                                                startTimer();
                                                resend = false;
                                              });
                                              print("Resend");

                                              //Resend in code
                                            },
                                            text: 'Resend',
                                          )
                                        ])
                                      : null,
                                )
                              ],
                              )
                            : null,
                      ),
                      Container(
                        child: correct == false
                            ? Column(children: [
                                Text('${_start} second(s)'),
                                Button(
                                  press: () {
                                    if (formKey.currentState!.validate()) {
                                      String sentCode =
                                          dateResponse['first_name'].toString();
                                      if (codeController.text == sentCode) {
                                        setState(() {
                                          correct = true;
                                        });
                                      }

                                      //Logging in code
                                    }
                                  },
                                  text: 'Submit',
                                )
                              ])
                            : const SizedBox.shrink(),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        child: correct == true
                            ? Column(
                                children: [
                                  PasswordFormField(
                                    controller: passwordController
                                  ),
                                  const SizedBox(height: 20),
                                  Button(
                                    press: () async {
                                      if (formKey.currentState!.validate()) {
                                        await service.submitData(
                                           widget.first_name,
                                            widget.last_name,
                                            widget.email,
                                            widget.phone_number,
                                            passwordController.text,
                                            widget.country,
                                            widget.city,
                                            "profile_picture_url"
                                        );
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => LoginScreen()));
                                      }
                                    },
                                    text: 'Submit',
                                  )
                                ],
                              )
                            : const SizedBox.shrink(),
                      )
                    ],
                  ),
                ))
          ],
        ));
  }
}
