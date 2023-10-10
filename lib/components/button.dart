import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button({super.key, required this.text, required this.press});

  final String text;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: theme.buttonTheme.colorScheme?.primary,
          elevation: 2,
          fixedSize: Size(ScreenUtils.isTablet(context) ? 200 : 150,
              ScreenUtils.isTablet(context) ? 50 : 35)),
      onPressed: press,
      child: Text(
        text,
        style: TextStyle(
          color: theme.buttonTheme.colorScheme?.secondary,
          fontSize: ScreenUtils.isTablet(context) ? 20 : 14,
        ),
      ),
    );
  }
}
