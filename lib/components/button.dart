import 'package:e_commerce/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Button extends StatelessWidget {
  final String text;
  final VoidCallback press;
  final bool awaitResponse;
  final bool enabled;

  const Button(
      {super.key,
      required this.text,
      required this.press,
      this.enabled = true,
      this.awaitResponse = false});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: enabled
                ? theme.buttonTheme.colorScheme?.primary
                : theme.buttonTheme.colorScheme?.primaryContainer,
            elevation: 2,
        ),
        onPressed: awaitResponse
            ? null
            : enabled
                ? press
                : null,
        child: awaitResponse
            ? SizedBox(
                width: 20.0.w,
                height: 20.0.h,
                child: CircularProgressIndicator(
                    color: theme.buttonTheme.colorScheme?.secondary,
                    strokeWidth: 2.0))
            : Text(
                text,
                style: TextStyle(
                  color: theme.buttonTheme.colorScheme?.secondary,
                  fontSize: ScreenUtils.isTablet(context) ? 12.sp : 14.sp,
                ),
              ),
      ),
    );
  }
}
