import 'package:e_commerce/screens/login%20pages/login.dart';
import 'package:flutter/material.dart';

import '../../components/Button.dart';
class Initial_Login extends StatefulWidget {
  const Initial_Login({super.key});

  @override
  State<Initial_Login> createState() => _Initial_LoginState();
}

class _Initial_LoginState extends State<Initial_Login> {
  @override
  Widget build(BuildContext context) {
    return Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           Icon(
             Icons.perm_identity_outlined,
             size: 24.0,
           ),
           Text('Login to access your account details and orders'),
           Button(press: (){
             Navigator.push(
               context,
               MaterialPageRoute(builder: (context) => const Login()),
             );
           },text: 'Login',)

         ],
       ),

    );
  }
}
