
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/change_password_screen.dart';
import 'package:e_commerce/screens/auth/validate.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../components/verify_account_component.dart';
class UserDetails extends StatefulWidget {
  User? user;
  UserDetails({super.key, this.user});

  @override
  State<UserDetails> createState() => _UserDetailsState();
}
class _UserDetailsState extends State<UserDetails> {

  // // *****************  This code will be executed when the real api is done do not delete it*****************
//   void getData() async{
//     var res = await http.get(Uri.parse("https://reqres.in/api/users/2/") );
//     var r = json.decode(res.body);
//     setState(() {
//       user = User.fromJson(r);
//       circular = false;
//     });
//     print(r);
// }   // *****************  This code will be executed when the real api is done do not delete it*****************

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        actions:[
          TextButton(
            onPressed: () async {
              final SharedPreferences shared = await SharedPreferences.getInstance();
              shared.remove('email');
              await shared.clear();
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MainLayoutScreen()));
            },
            child: Text("Log out", style: const TextStyle(color: AppColors.primary, fontSize: 12)),
          )
        ]
      ),
    backgroundColor: const Color(0xFFffffff),
    body: Padding(
      padding: EdgeInsets.symmetric(horizontal: 17),
      child: ListView(
          scrollDirection: Axis.vertical,
          children: [

            CircleAvatar(
              backgroundColor: AppColors.primary,
              radius: 50,
              child: Text("FL", style: const TextStyle(color: AppColors.card, fontSize: 20)),
            ),
            SizedBox(height:10),
            Center(
                child: Text("Firstname Lastname", style: const TextStyle(color: AppColors.primary, fontSize: 20))
            ),
            SizedBox(height:30),
            VerifyAccount(
              label: "Email",
              onpress: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Validate(label: "Email")));
              },
            ),
            SizedBox(height:10),
            VerifyAccount(
              label: "Phone number",
              onpress: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Validate(label: "Phone number")));
              },
            ),
            SizedBox(height:10),
            ListTile(
              onTap: (){},
              leading: Icon(Icons.location_city),
              title: Text("My orders"),
              trailing: Icon(Icons.chevron_right_outlined),
            ),
            ListTile(
              onTap: (){},
              leading: Icon(Icons.location_city),
              title: Text("Addresses"),
              trailing: Icon(Icons.chevron_right_outlined),
            ),
            ListTile(
              onTap: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ChangePassword()));
              },
              leading: Icon(Icons.password),
              title: Text("Change Password"),
              trailing: const Icon(Icons.chevron_right_outlined),
            ),
            ListTile(
              onTap: (){},
              leading: Icon(Icons.privacy_tip),
              title: Text("Privacy Policy"),
              trailing: Icon(Icons.chevron_right_outlined),
            ),
            ListTile(
              onTap: (){},
              leading: Icon(Icons.delete),
              title: Text("Delete your account"),
              trailing: Icon(Icons.chevron_right_outlined),
            ),

            SizedBox(height:10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children:[
                  Text("Personal Details", style: TextStyle(color: AppColors.greyDarker, fontSize: 16)),
                  Text("Firstname Lastname",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
                  Text("Email",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
                  Text("Phone number",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
                  Text("Country",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
                ]
              ),
            )


          ]
      )
    )
      );
  }
}
