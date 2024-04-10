import 'package:e_commerce/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Button extends StatelessWidget {
  final String text;
  final VoidCallback press;
  final bool awaitResponse;
  final bool enabled;
  final double? width;

  const Button(
      {super.key,
      required this.text,
      required this.press,
      this.enabled = true,
      this.awaitResponse = false, this.width});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return SizedBox(
      width: width ?? 200.w,
      height: 45.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: enabled
              ? theme.buttonTheme.colorScheme?.primary
              : theme.buttonTheme.colorScheme?.primaryContainer,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: AppTheme.allBorderRadius),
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
                  fontSize: 13.sp,
                ),
              ),
      ),
    );
  }
}
