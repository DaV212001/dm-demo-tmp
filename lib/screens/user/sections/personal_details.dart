import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class PersonalDetails extends StatelessWidget {

  const PersonalDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 17),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text("Personal Details",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 16)),
            Text("Firstname Lastname",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 14)),
            Text("Email",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 14)),
            Text("Phone number",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 14)),
            Text("Country",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 14)),
          ]),
    );
  }
}
