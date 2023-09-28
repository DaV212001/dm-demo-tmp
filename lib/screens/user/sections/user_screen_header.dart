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
  void getUser() async { //Later this should be fetched in the post_login screen
    try{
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
    }catch(e){
      print("error ${e}");
    }
  }

  @override
  initState() {
    getUser();
    super.initState();
  }
  final double coverHeight = 210;
  final double imageHeight = 144;
  @override
  Widget build(BuildContext context) {
    final bottom = coverHeight/2;
    final top = coverHeight - imageHeight / 2;
    return Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: bottom),
            child: Container(
                height: coverHeight,
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/profile_background.jpg"),
                      fit: BoxFit.cover
                    ),
                  color: Colors.black,
                )
            ),
          ),Positioned(
            top:top,
            child: Column(
              children: [
                Center(
                  child: first_name==""?CircularProgressIndicator(): Container(
                      decoration: BoxDecoration(
                          border: Border.all(width: 5, color: AppColors.grey),
                          borderRadius: BorderRadius.circular(100)
                      ),
                      child: CircleAvatar(
                          backgroundColor: AppColors.primary,
                          // backgroundImage: NetworkImage("assets/images/laptop.png"),
                          // TODO profile picture will be added when the profile picture link on the api is fixed
                          radius: imageHeight/2,
                          child: Text("${first_name[0].toUpperCase()}",
                              style:TextStyle(color: Colors.white))
                      )
                  ),
                ),
                const SizedBox(width: 8),
                Center(child: first_name==""?CircularProgressIndicator():
                Text("${first_name} ${last_name}", style: TextStyle(color: AppColors.primary, fontSize: 20)))
              ],
            ),
          )
        ]
    );
  }
}

