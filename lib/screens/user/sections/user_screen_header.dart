import 'package:e_commerce/components/profile_widget.dart';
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
    String firstName = user.firstName;
    String lastName = user.lastName;
    String formattedName = "${firstName[0].toUpperCase()}${firstName.substring(
        1).toLowerCase()} ${lastName[0].toUpperCase()}${lastName.substring(1)
        .toLowerCase()}";

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ProfileWidget(imagePath: user.profilePicture, onClicked: () {}),
        const SizedBox(height: 5),
        Text("$formattedName",
            style: TextStyle(color: theme.primaryColor, fontSize: 20)),
        const SizedBox(height: 5),
        Text("${user.email}",
            style: TextStyle(color: theme.colorScheme.tertiary, fontSize: 15)),
        const SizedBox(height: 15),
      ],
    );
  }
}
