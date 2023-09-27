import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PersonalDetails extends StatelessWidget {
  final String first_name;
  final String last_name;
  final String email;
  final String phone;
  PersonalDetails({super.key,
    required this.first_name,
    required this.last_name,
    required this.email,
    required this.phone});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 17),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text("personal_details".tr(),
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 16)),
            Text("${first_name} ${last_name}",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 14)),
            Text("${email}",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 14)),
            Text("${phone}",
                style: TextStyle(
                    color: AppColors.greyDarker, fontSize: 14)),
          ]),
    );
  }
}
