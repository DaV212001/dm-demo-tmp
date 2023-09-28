import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';

class PreLoginUserScreen extends StatefulWidget {
  const PreLoginUserScreen({super.key});

  @override
  State<PreLoginUserScreen> createState() => _PreLoginUserScreenState();
}

class _PreLoginUserScreenState extends State<PreLoginUserScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 40,
        right: 40,
        top: 50,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.perm_identity_outlined,
              size: 24.0,
            ),
            const Center(child:Text('Login to access your account details and orders',)),
            Button(press: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },text: 'Login',)
          ],
        ),
      ),
    );
  }
}
