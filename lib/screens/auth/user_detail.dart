
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/auth/change_password_screen.dart';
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

  // // *****************  This code will be executed when the real api is done do not delete it*****************  This code will be executed when the real api is done do not delete it*****************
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
          title: const Text("User Details",style: TextStyle(color: AppColors.primary),),
        actions:[
          TextButton(
            onPressed: () async {
              final SharedPreferences shared = await SharedPreferences.getInstance();
              shared.remove('email');
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MainLayoutScreen()));
            },
            child: Text("Log out", style: const TextStyle(color: AppColors.primary, fontSize: 17)),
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
              radius: 80,
              child: Text("${widget.user!.first_name?[0]!}${widget.user!.last_name?[0]!}"),
            ),
            SizedBox(height:10),
            Center(
                child: Text("${widget.user?.first_name!} ${widget.user?.last_name!}", style: const TextStyle(color: AppColors.primary, fontSize: 20))
            ),
            SizedBox(height:10),
            VerifyAccount(
              label: "Email",
              onpress: (){

              },
            ),
            SizedBox(height:10),
            VerifyAccount(
              label: "Phone number",
              onpress: (){

              },
            ),
            SizedBox(height:10),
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
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Personal Details", style: TextStyle(color: AppColors.greyDarker, fontSize: 16)),
                SizedBox(height:10),
                Text("${widget.user?.first_name!} ${widget.user?.last_name!}",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
                SizedBox(height:10),
                Text("${widget.user?.email!}",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
                SizedBox(height:10),
                Text("${widget.user?.phone_number!}",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
                SizedBox(height:10),
                Text("${widget.user?.country!}",style: TextStyle(color: AppColors.greyDarker, fontSize: 14)),
              ],
            )


          ]
      )
    )
      );
  }
}
