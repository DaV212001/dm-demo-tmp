import 'dart:convert';

import 'package:e_commerce/components/loading.dart';
import 'package:e_commerce/components/main_app_bar.dart';
import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/screens/main_layout_screen.dart';
import 'package:e_commerce/screens/user/sections/personal_details.dart';
import 'package:e_commerce/screens/user/sections/route_list.dart';
import 'package:e_commerce/screens/user/sections/user_screen_header.dart';
import 'package:e_commerce/screens/user/sections/validation_alert_list.dart';
import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class PostLoginUserScreen extends StatefulWidget {
  PostLoginUserScreen({super.key});

  @override
  State<PostLoginUserScreen> createState() => _PostLoginUserScreenState();
}

class _PostLoginUserScreenState extends State<PostLoginUserScreen> {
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

  late final jsonData;

  Future<void> getUserData() async {
    final SharedPreferences shared = await SharedPreferences.getInstance();
    var access_token = shared.getString('access_token');
    var token = User.token;
    print("=====token===========${token}");
    // Make a request to the user endpoint of the API.
    final response = await http.get(
      Uri.parse("https://api.digitalmerkato.co/api/account"),
      headers: {
        "Content-type": "application/json",
        'Authorization': 'Bearer $token',
      },
    );

    // Check the response status code.
    if (response.statusCode == 200) {
      // The request was successful.
      final jsonData = json.decode(response.body);
      print("=====${jsonData['data']}");
      print("=====${jsonData['data']['first_name']}");
    } else {
      // The request failed.
      throw Exception('Failed to get user data');
    }
  }

  var mapofuser;
  late String first_name = '';
  late String last_name = '';
  late String email = '';
  late String phone = '';

  void getUser() async {
    try {
      UserService user = UserService();
      mapofuser = await user.fetchUser();
      print("map of user == ${mapofuser}");
      print("name = ${mapofuser.firstName}");
      setState(() {
        first_name = mapofuser.firstName;
        last_name = mapofuser.lastName;
        email = mapofuser.email;
        phone = mapofuser.phone;
        print("first_name = ${first_name}");
      });
    } catch (e) {
      print("error ${e}");
    }
  }

  @override
  void initState() {
    getUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: MainAppBar(
          hasBackButton: false,
          hasSearchField: false,
          specialAction: [
            TextButton(
              onPressed: () async {
                final SharedPreferences shared =
                    await SharedPreferences.getInstance();
                shared.remove('email');
                await shared.clear();
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const MainLayoutScreen()));
              },
              child: Text("log_out".tr(),
                  style: TextStyle(color: AppColors.primary, fontSize: 12)),
            )
          ],
        ),
        backgroundColor: const Color(0xFFffffff),
        body: Center(
            child: first_name == ""
                ? const Loading()
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    child: ListView(
                        physics: const NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        children: [
                          UserScreenHeader(),
                          const SizedBox(height: 30),
                          const ValidationAlertList(),
                          const SizedBox(height: 10),
                          const RouteList(),
                          const SizedBox(height: 10),
                          PersonalDetails(
                              first_name: first_name,
                              last_name: last_name,
                              email: email,
                              phone: phone),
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
                                      context.setLocale(Locale('om'));
                                    });
                                  }),
                              TextButton(
                                  child: Text("ትግርኛ"),
                                  onPressed: () {
                                    setState(() {
                                      context.setLocale(Locale('ti'));
                                    });
                                  }),
                              TextButton(
                                  child: Text("Somali"),
                                  onPressed: () {
                                    setState(() {
                                      context.setLocale(Locale('so'));
                                    });
                                  }),
                            ],
                          )

                        ]))));
  }
}
