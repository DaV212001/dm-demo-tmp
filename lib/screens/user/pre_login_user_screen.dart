import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PreLoginUserScreen extends StatefulWidget {
  const PreLoginUserScreen({super.key});

  @override
  State<PreLoginUserScreen> createState() => _PreLoginUserScreenState();
}

class _PreLoginUserScreenState extends State<PreLoginUserScreen> {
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
           Text("why_login".tr()),
           Button(press: (){
             Navigator.push(
               context,
               MaterialPageRoute(builder: (context) => const LoginScreen()),
             );
           },text: 'login'.tr(),),
           Row(
             children: [
               TextButton(
                   child: Text("አማርኛ"),
                   onPressed: () {
                     setState(() {
                       context.setLocale(Locale('am'));
                     });
                   }),
               TextButton(
                   child: Text("English"),
                   onPressed: () {
                     setState(() {
                       context.setLocale(Locale('en'));
                     });
                   }),
               TextButton(
                   child: Text("Afaan Oromoo"),
                   onPressed: () {
                     setState(() {
                       context.setLocale(Locale('en', 'GB'));
                     });
                   }),
               TextButton(
                   child: Text("ትግርኛ"),
                   onPressed: () {
                     setState(() {
                       context.setLocale(Locale('en', 'AU'));
                     });
                   }),
               TextButton(
                   child: Text("Somali"),
                   onPressed: () {
                     setState(() {
                       context.setLocale(Locale('en', 'GB'));
                     });
                   }),
             ],
           )
         ],
       ),
    );
  }
}
