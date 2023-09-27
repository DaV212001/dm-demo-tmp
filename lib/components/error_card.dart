import 'package:e_commerce/components/button.dart';
import 'package:e_commerce/utils/app_colors.dart';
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
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text("No internet connection",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.greyDarker,
                fontSize: 20,
                fontWeight: FontWeight.bold
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text("Check your connection and refresh the page.",
            textAlign: TextAlign.center,
            style: TextStyle(
                color: AppColors.greyDarker,
                fontSize: 15,
                fontWeight: FontWeight.bold
            ),
          ),
        ),
        Button(
          text: "Refresh",
          press: refresh,
        )
      ],
    );
  }
}
