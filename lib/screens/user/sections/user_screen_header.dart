import 'package:e_commerce/models/user.dart';
import 'package:flutter/material.dart';

class UserScreenHeader extends StatelessWidget {
  final User user;

  UserScreenHeader({super.key, required this.user});

  final double coverHeight = 210;

  final double imageHeight = 144;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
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
                  color: theme.scaffoldBackgroundColor,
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
                        border: Border.all(
                            width: 5,
                            color: theme.colorScheme.secondaryContainer),
                        borderRadius: BorderRadius.circular(100)),
                    child: CircleAvatar(
                        backgroundColor: theme.primaryColor,
                        // backgroundImage: NetworkImage(user.profilePicture),
                        // TODO profile picture will be added when the profile picture link on the api is fixed
                        radius: imageHeight / 2,
                        child: Text(firstName,
                            style: TextStyle(color: theme.cardColor)))),
                const SizedBox(width: 8),
                Text("$firstName $lastName",
                    style: TextStyle(color: theme.primaryColor, fontSize: 20))
              ],
            ),
          )
        ]);
  }
}
