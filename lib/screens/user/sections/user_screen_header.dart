import 'package:e_commerce/services/user_service.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class UserScreenHeader extends StatefulWidget {
  UserScreenHeader({super.key});

  @override
  State<UserScreenHeader> createState() => _UserScreenHeaderState();
}

class _UserScreenHeaderState extends State<UserScreenHeader> {

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        CircleAvatar(
          backgroundColor: AppColors.primary,
          radius: 50,
          child: Text("FL", style: TextStyle(color: AppColors.card, fontSize: 20)),
        ),
        SizedBox(height: 10),
        Center(
          child: Text("Firstname Lastname", style: TextStyle(color: AppColors.primary, fontSize: 20)),
        ),
      ],
    )
    ;
  }
}

