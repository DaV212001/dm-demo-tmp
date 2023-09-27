import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ErrorCard extends StatelessWidget {
  final VoidCallback refresh;
  const ErrorCard({super.key, required this.refresh});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          "assets/images/no_connection.svg",
          width: 300,
          height: 300,
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("no_connection".tr(),
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.greyDarker,
                fontSize: 20,
                fontWeight: FontWeight.bold
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("no_connection_text".tr(),
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.greyDarker,
                fontSize: 15,
                fontWeight: FontWeight.bold
            ),
          ),
        ),
        Button(
          text: "refresh".tr(),
          press: refresh,
        )
      ],
    );
  }
}
