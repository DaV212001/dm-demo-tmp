import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  Button({super.key, required this.text, required this.press, required this.awaitResponse});

  final String text;
  final VoidCallback press;
  late bool awaitResponse;
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return ElevatedButton(

      style: ElevatedButton.styleFrom(
          backgroundColor: theme.buttonTheme.colorScheme?.primary,
          elevation: 2,
          fixedSize: Size(ScreenUtils.isTablet(context) ? 200 : 150,
              ScreenUtils.isTablet(context) ? 50 : 35)),
      onPressed: awaitResponse ? null : press,
      child: awaitResponse
          ? SizedBox(
          width: 20.0,
          height: 20.0,
          child: CircularProgressIndicator(color: theme.buttonTheme.colorScheme?.secondary, strokeWidth: 2.0
          )
      ): Text(
        text,
        style: TextStyle(
          color: theme.buttonTheme.colorScheme?.secondary,
          fontSize: ScreenUtils.isTablet(context) ? 20 : 14,
        ),
      ),
    );
  }
}
