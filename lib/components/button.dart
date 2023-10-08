import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button({super.key, required this.text, required this.press});

  final String text;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          elevation: 2,
          fixedSize: Size(ScreenUtils.isTablet(context) ? 200 : 150,
              ScreenUtils.isTablet(context) ? 50 : 35)),
      onPressed: press,
      child: Text(
        text,
        style: TextStyle(
          fontSize: ScreenUtils.isTablet(context) ? 20 : 14,
        ),
      ),
    );
  }
}
