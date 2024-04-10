import 'package:e_commerce/theme/app_theme.dart';
import 'package:e_commerce/utils/screen_utils.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordFormField extends StatefulWidget {
  final TextEditingController controller;
  final String label;

  const PasswordFormField(
      {super.key, required this.controller, required this.label});

  @override
  State<PasswordFormField> createState() => _PasswordFormFieldState();
}

class _PasswordFormFieldState extends State<PasswordFormField> {
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    final bool isTablet = ScreenUtils.isTablet(context);
    return TextFormField(
        keyboardType: TextInputType.text,
        obscureText: obscure,
        controller: widget.controller,
        style: isTablet ? AppTheme.inputFieldStyleTablet : null,
        decoration: InputDecoration(
          labelText: widget.label,
          border: const OutlineInputBorder(),
          prefixIcon: Icon(
            Icons.lock,
            size: isTablet ? 15.sp : null,
          ),
          focusColor: Theme.of(context).primaryColor,
          suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  if (obscure == true) {
                    obscure = false;
                  } else {
                    obscure = true;
                  }
                });
              },
              icon: obscure
                  ? Icon(
                      Icons.visibility_off,
                      size: isTablet ? 15.sp : null,
                    )
                  : Icon(
                      Icons.visibility,
                      size: isTablet ? 15.sp : null,
                    )),
          prefixIconConstraints:
              isTablet ? AppTheme.inputFieldIconTablet : null,
          errorStyle: isTablet ? AppTheme.inputFieldErrorStyleTablet : null,
          suffixIconConstraints:
              isTablet ? AppTheme.inputFieldIconTablet : null,
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "password_is_required".tr();
          }
          // } else if (widget.controller.text.length < 8) {
          //   return "password_length_error".tr();
          // } else if (!RegExp(r'(?=.*?[A-Z])').hasMatch(value)) {
          //   return "password_capital_error".tr();
          // } else if (!RegExp(r'(?=.*?[a-z])').hasMatch(value)) {
          //   return "password_small_error".tr();
          // } else if (!RegExp(r'(?=.*?[0-9])').hasMatch(value)) {
          //   return "password_number_error".tr();
          // } else if (!RegExp(r'(?=.*?[!@#\\$&*~])').hasMatch(value)) {
          //   return "password_symbol_error".tr();
          // }
          return null;
        });
  }
}
