import 'package:e_commerce/models/user.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class UserScreenHeader extends StatelessWidget {
  final User user;

  UserScreenHeader({super.key, required this.user});

  final double coverHeight = 210;

  final double imageHeight = 144;

  @override
  Widget build(BuildContext context) {
    final bottom = coverHeight / 2;
    final top = coverHeight - imageHeight / 2;
    final String firstName = user.firstName![0].toUpperCase();
    final String lastName = user.lastName![0].toUpperCase();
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
                      fit: BoxFit.cover),
                  color: Colors.black,
                )),
          ),
          Positioned(
            top: top,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                    decoration: BoxDecoration(
                        border: Border.all(width: 5, color: AppColors.grey),
                        borderRadius: BorderRadius.circular(100)),
                    child: CircleAvatar(
                        backgroundColor: AppColors.primary,
                        // backgroundImage: NetworkImage(user.profilePicture),
                        // TODO profile picture will be added when the profile picture link on the api is fixed
                        radius: imageHeight / 2,
                        child: Text(firstName,
                            style: TextStyle(color: Colors.white)))),
                const SizedBox(width: 8),
                Text("$firstName $lastName",
                    style: TextStyle(color: AppColors.primary, fontSize: 20))
              ],
            ),
          )
        ]);
  }
}
