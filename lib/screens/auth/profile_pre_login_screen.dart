import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';

class ProfilePreLoginScreen extends StatefulWidget {
  const ProfilePreLoginScreen({super.key});

  @override
  State<ProfilePreLoginScreen> createState() => _ProfilePreLoginScreenState();
}

class _ProfilePreLoginScreenState extends State<ProfilePreLoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Center(
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           const Icon(
             Icons.perm_identity_outlined,
             size: 24.0,
           ),
           const Text('Login to access your account details and orders',),
           Button(press: (){
             Navigator.push(
               context,
               MaterialPageRoute(builder: (context) => const LoginScreen()),
             );
           },text: 'Login',)
         ],
       ),
    );
  }
}
