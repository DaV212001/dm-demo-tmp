import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class UserScreenHeader extends StatefulWidget {
  UserScreenHeader({super.key});

  @override
  State<UserScreenHeader> createState() => _UserScreenHeaderState();
}

class _UserScreenHeaderState extends State<UserScreenHeader> {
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
  initState() {
    getUser();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: first_name == ""
          ? CircularProgressIndicator()
          : Column(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primary,
                  radius: 50,
                  child: Text(
                      "${first_name[0].toUpperCase()}${last_name[0].toUpperCase()}",
                      style: TextStyle(color: AppColors.card, fontSize: 20)),
                ),
                SizedBox(height: 10),
                Center(
                  child: Text("${first_name} ${last_name}",
                      style: TextStyle(color: AppColors.primary, fontSize: 20)),
                ),
              ],
            ),
    );
  }
}
